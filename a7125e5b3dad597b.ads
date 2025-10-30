generic
    type Item_Type is private;
package Generic_List is
    
    type List is limited private;
    
    -- Cria uma nova lista vazia
    function Create return List;
    
    -- Adiciona um item ao final da lista
    procedure Append(L : in out List; Item : in Item_Type);
    
    -- Remove o último item da lista
    procedure Remove_Last(L : in out List);
    
    -- Obtém o número de elementos na lista
    function Length(L : in List) return Natural;
    
    -- Verifica se a lista está vazia
    function Is_Empty(L : in List) return Boolean;
    
    -- Limpa todos os elementos da lista
    procedure Clear(L : in out List);
    
    -- Tipo para iteração
    type Cursor is private;
    
    -- Obtém o primeiro elemento
    function First(L : in List) return Cursor;
    
    -- Obtém o próximo elemento
    function Next(C : in Cursor) return Cursor;
    
    -- Verifica se o cursor é válido
    function Has_Element(C : in Cursor) return Boolean;
    
    -- Obtém o elemento atual
    function Element(C : in Cursor) return Item_Type;
    
private
    type Node;
    type Node_Ptr is access Node;
    
    type Node is record
        Data : Item_Type;
        Next : Node_Ptr := null;
    end record;
    
    type List is record
        Head : Node_Ptr := null;
        Size : Natural := 0;
    end record;
    
    type Cursor is record
        Current : Node_Ptr := null;
    end record;

end Generic_List;