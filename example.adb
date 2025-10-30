with Ada.Text_IO; use Ada.Text_IO;
with Generic_List;

procedure Example is
   package Integer_Lists is new Generic_List(Integer);
   use Integer_Lists;
   
   My_List : List := Create;
   Item : Integer;
   C : Cursor;
begin
   Put_Line("Criando uma lista de inteiros...");
   
   -- Adicionando alguns elementos
   Append(My_List, 10);
   Append(My_List, 20);
   Append(My_List, 30);
   
   Put_Line("Tamanho da lista: " & Integer'Image(Length(My_List)));
   
   -- Iterando pela lista
   C := First(My_List);
   while Has_Element(C) loop
      Item := Element(C);
      Put_Line("Elemento: " & Integer'Image(Item));
      C := Next(C);
   end loop;
   
   -- Adicionando mais um elemento
   Append(My_List, 40);
   Put_Line("Após adicionar 40, novo tamanho: " & Integer'Image(Length(My_List)));
   
   -- Verificando se está vazia
   Put_Line("A lista está vazia? " & Boolean'Image(Is_Empty(My_List)));
   
   -- Limpando a lista
   Clear(My_List);
   Put_Line("Após limpar, tamanho: " & Integer'Image(Length(My_List)));
   Put_Line("A lista está vazia? " & Boolean'Image(Is_Empty(My_List)));
   
end Example;