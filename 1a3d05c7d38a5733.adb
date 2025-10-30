package body Generic_List is
    
    function Create return List is
        Result : List;
    begin
        return Result;
    end Create;
    
    procedure Append(L : in out List; Item : in Item_Type) is
        New_Node : constant Node_Ptr := new Node'(Data => Item, Next => null);
    begin
        if L.Head = null then
            L.Head := New_Node;
        else
            declare
                Current : Node_Ptr := L.Head;
            begin
                while Current.Next /= null loop
                    Current := Current.Next;
                end loop;
                Current.Next := New_Node;
            end;
        end if;
        L.Size := L.Size + 1;
    end Append;
    
    procedure Remove_Last(L : in out List) is
        Current : Node_Ptr := L.Head;
        Previous : Node_Ptr := null;
    begin
        if Current = null then
            return; -- Lista vazia
        end if;
        
        if Current.Next = null then
            -- Apenas um elemento
            Free(L.Head);
            L.Head := null;
        else
            -- Encontrar o último elemento
            while Current.Next /= null loop
                Previous := Current;
                Current := Current.Next;
            end loop;
            
            if Previous /= null then
                Previous.Next := null;
            end if;
            
            Free(Current);
        end if;
        
        L.Size := L.Size - 1;
    end Remove_Last;
    
    function Length(L : in List) return Natural is
    begin
        return L.Size;
    end Length;
    
    function Is_Empty(L : in List) return Boolean is
    begin
        return L.Size = 0;
    end Is_Empty;
    
    procedure Clear(L : in out List) is
        Current : Node_Ptr := L.Head;
        Temp : Node_Ptr;
    begin
        while Current /= null loop
            Temp := Current.Next;
            Free(Current);
            Current := Temp;
        end loop;
        L.Head := null;
        L.Size := 0;
    end Clear;
    
    function First(L : in List) return Cursor is
        Result : Cursor;
    begin
        Result.Current := L.Head;
        return Result;
    end First;
    
    function Next(C : in Cursor) return Cursor is
        Result : Cursor;
    begin
        if C.Current /= null then
            Result.Current := C.Current.Next;
        end if;
        return Result;
    end Next;
    
    function Has_Element(C : in Cursor) return Boolean is
    begin
        return C.Current /= null;
    end Has_Element;
    
    function Element(C : in Cursor) return Item_Type is
    begin
        return C.Current.Data;
    end Element;

end Generic_List;