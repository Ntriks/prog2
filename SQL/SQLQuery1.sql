use Your¿partment

go
alter trigger ghcumrd on Sale
after delete as
begin

	declare @i int
	declare @a int
	declare @price int

	set @i = 1
	set @price = 0

	set @a = (select max(Id) from Sale) + 1

	while @i < @a
	begin
		set @price += (select Price from Sale where Id = @i)
		set @i += 1
	end
	print @price

end

delete Sale where Id = 5