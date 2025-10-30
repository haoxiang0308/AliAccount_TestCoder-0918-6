#!/usr/bin/env python3
"""
Exemplo de implementação de servidor e cliente para o serviço Thrift definido
"""

import sys
import random
from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol
from thrift.server import TServer

# Importar os módulos gerados
sys.path.append('gen-py')
from exemplo_servico import ServicoExemplo
from exemplo_servico.ttypes import *

class ServicoExemploHandler:
    def __init__(self):
        self.usuarios = {}
        self.proximo_id = 1

    def obterUsuario(self, id_usuario):
        """Método para obter um usuário pelo ID"""
        print(f"Recebida requisição para obter usuário com ID: {id_usuario}")
        if id_usuario in self.usuarios:
            return self.usuarios[id_usuario]
        else:
            # Retorna um usuário fictício para demonstração
            usuario = Usuario()
            usuario.id = id_usuario
            usuario.nome = f"Usuário {id_usuario}"
            usuario.email = f"usuario{id_usuario}@exemplo.com"
            return usuario

    def criarUsuario(self, usuario):
        """Método para criar um novo usuário"""
        print(f"Recebida requisição para criar usuário: {usuario.nome}")
        usuario.id = self.proximo_id
        self.usuarios[self.proximo_id] = usuario
        self.proximo_id += 1
        
        resposta = MensagemResposta()
        resposta.sucesso = True
        resposta.mensagem = f"Usuário {usuario.nome} criado com sucesso com ID {usuario.id}"
        return resposta

    def atualizarUsuario(self, usuario):
        """Método para atualizar um usuário existente"""
        print(f"Recebida requisição para atualizar usuário: {usuario.id}")
        if usuario.id in self.usuarios:
            self.usuarios[usuario.id] = usuario
            resposta = MensagemResposta()
            resposta.sucesso = True
            resposta.mensagem = f"Usuário {usuario.id} atualizado com sucesso"
            return resposta
        else:
            resposta = MensagemResposta()
            resposta.sucesso = False
            resposta.mensagem = f"Usuário {usuario.id} não encontrado"
            return resposta

    def deletarUsuario(self, id_usuario):
        """Método para deletar um usuário"""
        print(f"Recebida requisição para deletar usuário com ID: {id_usuario}")
        if id_usuario in self.usuarios:
            del self.usuarios[id_usuario]
            resposta = MensagemResposta()
            resposta.sucesso = True
            resposta.mensagem = f"Usuário {id_usuario} deletado com sucesso"
            return resposta
        else:
            resposta = MensagemResposta()
            resposta.sucesso = False
            resposta.mensagem = f"Usuário {id_usuario} não encontrado"
            return resposta

    def saudacao(self, nome):
        """Método simples de exemplo"""
        print(f"Recebida requisição de saudação para: {nome}")
        return f"Olá, {nome}! Bem-vindo ao serviço Thrift."

    def obterListaExemplo(self):
        """Método que retorna uma lista de strings"""
        print("Recebida requisição para obter lista de exemplo")
        return ["item1", "item2", "item3", "item4", "item5"]

def iniciar_servidor():
    """Função para iniciar o servidor Thrift"""
    handler = ServicoExemploHandler()
    processor = ServicoExemplo.Processor(handler)
    transport = TSocket.TServerSocket(host="127.0.0.1", port=9090)
    tfactory = TTransport.TBufferedTransportFactory()
    pfactory = TBinaryProtocol.TBinaryProtocolFactory()

    server = TServer.TSimpleServer(processor, transport, tfactory, pfactory)

    print("Servidor Thrift iniciado na porta 9090...")
    print("Pressione Ctrl+C para parar o servidor")
    try:
        server.serve()
    except KeyboardInterrupt:
        print("\nServidor interrompido.")

def iniciar_cliente():
    """Função para demonstrar o uso do cliente Thrift"""
    # Configurar conexão com o servidor
    transport = TSocket.TSocket("127.0.0.1", 9090)
    transport = TTransport.TBufferedTransport(transport)
    protocol = TBinaryProtocol.TBinaryProtocol(transport)
    client = ServicoExemplo.Client(protocol)

    try:
        transport.open()
        
        print("=== Testando métodos do serviço Thrift ===")
        
        # Testar método de saudação
        resultado = client.saudacao("Cliente Thrift")
        print(f"Saudação: {resultado}")
        
        # Testar método de lista
        lista = client.obterListaExemplo()
        print(f"Lista de exemplo: {lista}")
        
        # Criar um novo usuário
        usuario = Usuario()
        usuario.nome = "João Silva"
        usuario.email = "joao.silva@exemplo.com"
        
        resposta = client.criarUsuario(usuario)
        print(f"Criar usuário: {resposta.mensagem}")
        
        # Obter o usuário criado
        if resposta.sucesso:
            id_usuario = 1  # O primeiro usuário terá ID 1
            usuario_obtido = client.obterUsuario(id_usuario)
            print(f"Usuário obtido - ID: {usuario_obtido.id}, Nome: {usuario_obtido.nome}, Email: {usuario_obtido.email}")
        
        # Atualizar o usuário
        if resposta.sucesso:
            usuario_atualizado = Usuario()
            usuario_atualizado.id = id_usuario
            usuario_atualizado.nome = "João Silva Atualizado"
            usuario_atualizado.email = "joao.silva.atualizado@exemplo.com"
            
            resposta_atualizacao = client.atualizarUsuario(usuario_atualizado)
            print(f"Atualizar usuário: {resposta_atualizacao.mensagem}")
        
        # Deletar o usuário
        resposta_delecao = client.deletarUsuario(id_usuario)
        print(f"Deletar usuário: {resposta_delecao.mensagem}")
        
    except Exception as e:
        print(f"Erro na comunicação com o servidor: {e}")
    finally:
        transport.close()

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Uso: python exemplo_servico_thrift.py [servidor|cliente]")
        sys.exit(1)
    
    if sys.argv[1] == "servidor":
        iniciar_servidor()
    elif sys.argv[1] == "cliente":
        iniciar_cliente()
    else:
        print("Parâmetro inválido. Use 'servidor' ou 'cliente'.")
        sys.exit(1)