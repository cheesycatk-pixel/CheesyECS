local ecs = {
    worlds = {}
}

function ecs.new(WorldName)
    ecs.worlds[WorldName] = {
        Entities = {};
        Categories = {};
        Filters = {
            IS_IN_CATEGORY = false;
            IS_GLOBAL = false;
            IS_NUMBER = false;
            IS_STRING = false;
            IS_EMPTY = false;
        };
        FilterEntitySelect = nil;
        __PREV_SELECT_ENTITY__ = nil;

        filterFuncs = {
            function(world, name)
                for _, cat in pairs(world.Categories) do
                    if cat[name] then
                        world.Filters.IS_IN_CATEGORY = true
                        return
                    end
                end

                world.Filters.IS_IN_CATEGORY = false
            end;

            function(world, name)
                if world.Entities[name] then
                    world.Filters.IS_GLOBAL = true
                else
                    world.Filters.IS_GLOBAL = false
                end
            end;

            function(world, name)
                if type(world.Entities[name]) == "number" then
                    world.Filters.IS_NUMBER = true
                else
                    world.Filters.IS_NUMBER = false
                end
            end;

            function(world, name)
                if type(world.Entities[name]) == "string" then
                    world.Filters.IS_STRING = true
                else
                    world.Filters.IS_STRING = false
                end
            end;

            function(world, name)
                if name == nil then
                    world.Filters.IS_EMPTY = true
                elseif type(name) == "table" and next(name) == nil then
                    world.Filters.IS_EMPTY = true
                else
                    world.Filters.IS_EMPTY = false
                end
            end;
        };

        CreateEntity = function(self, Name, Data)
            self.Entities[Name] = Data
            return self.Entities[Name]
        end;

        RemoveEntity = function(self, Name)
            self.Entities[Name] = nil
        end;

        ChangeEntity = function(self, Name, Data)
            if self.Entities[Name] ~= nil then
                self.Entities[Name] = Data
            end
        end;

        GetEntity = function(self, Name)
            return self.Entities[Name]
        end;

        CreateCategory = function(self, Name)
            if self.Categories[Name] then
                return
            end
            self.Categories[Name] = {}
            return self.Categories[Name]
        end;

        RemoveCategory = function(self, Name)
            self.Categories[Name] = nil
        end;

        GetCategory = function(self, Name)
            return self.Categories[Name]
        end;

        AddToCategory = function(self, Category, Entity)
            if not self.Categories[Category] then
                return false
            end

            if self.Entities[Entity] == nil then
                return false
            end

            self.Categories[Category][Entity] = true
            return true
        end;

        RemoveFromCategory = function(self, Category, Entity)
            if self.Categories[Category][Entity] ~= nil then
                self.Categories[Category][Entity] = nil
            end
            return false
        end;

        ClearCategory = function(self, Name)
            self.Categories[Name] = {}
        end;

        SelectEntityFilter = function(self, Name)
            self.FilterEntitySelect = Name
        end;

        UpdateFilter = function(self)
            for i = 1, #self.filterFuncs do
                self.filterFuncs[i](self, self.FilterEntitySelect)
            end
        end;

        AddCustomFilter = function(self, name)
            self.Filters[name] = false
        end;

        AddCustomFilterFunction = function(self, func)
            if type(func) ~= "function" then warn("FilterFunctions only accepts function") return end
            table.insert(self.filterFuncs, func)
        end;

        GetCurrentFilter = function(self)
            return self.Filters
        end;

        GetEmptyFilter = function(self)
            local copy = {}

            for i, _ in pairs(self.GetCurrentFilter()) do
                copy[i] = false
            end

            return copy
        end;

        QueryCategoryFilter = function(self, catName, FilterList)
            local Select = {}

            self.__PREV_SELECT_ENTITY__ = self.FilterEntitySelect

            local category = self.Categories[catName]
            if not category then
                return Select
            end

            for i, _ in pairs(category) do
                self:SelectEntityFilter(i)
                self:UpdateFilter()

                local current = self:GetCurrentFilter()
                local result = true

                for name, value in pairs(FilterList) do
                    if current[name] ~= value then
                        result = false
                    end
                end

                if result then
                    local copy = {}

                    for k, v in pairs(current) do
                        copy[k] = v
                    end

                    Select[i] = copy
                end

                self.FilterEntitySelect = nil
            end

            self.FilterEntitySelect = self.__PREV_SELECT_ENTITY__
            self.__PREV_SELECT_ENTITY__ = nil

            return Select
        end;
    }

    return ecs.worlds[WorldName]
end

return ecs
