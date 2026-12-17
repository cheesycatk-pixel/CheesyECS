# CheesyECS
A small ECS i made for my game i'm currently working which is using using raylua

# HOW TO USE
## _Features_
- Multiple independent worlds
- Entity creation, removal, modification, and retrieval
- Category management
- Built-in entity filters
- Custom filter functions
- Category-based filtering and queries
- Extensible architecture

# _Getting Started_
- Creating a World:
Worlds are independent environments containing their own entities, categories, and filters


```lua
local ecs = require("ecs")

local world = ecs.new("MainWorld")
```

# _Creating Entities_
Create an entity by providing a name and its associated data

```lua
world:CreateEntity("Player", {
    Health = 100,
    Speed = 20
})

world:CreateEntity("Enemy", {
    Health = 50,
    Speed = 10
})
```

- Retrieve an entity:
```lua
local player = world:GetEntity("Player")
print(player.Health)
```
- Modify an entity:

```lua
world:ChangeEntity("Player", {
    Health = 80,
    Speed = 25
})
```
- Remove an entity:


```lua
world:RemoveEntity("Player")
```

# - _Categories_
Categories allow you to organize entities into groups

- Creating a Category:

```lua
world:CreateCategory("Characters")
Adding Entities to a Category
```
Categories are tables, so entities can currently be added manually:

```lua
world:GetCategory("Characters").Player = true
world:GetCategory("Characters").Enemy = true
```
Retrieving a Category:

```lua
local characters = world:GetCategory("Characters")
```
- Clearing a Category:

```lua
world:ClearCategory("Characters")
```
- Removing a Category:

```lua
world:RemoveCategory("Characters")
```
# _Filtering System_
The ECS includes a built-in filtering system that evaluates selected entities against a collection of conditions

- Selecting an Entity:

```lua
world:SelectEntityFilter("Player")
```
- Updating Filters:

```lua
world:UpdateFilter()
```
- Getting the Current Filter:

```lua
local filters = world:GetCurrentFilter()
```
- Built-in Filters:

- IS_IN_CATEGORY - Checks whether the selected entity belongs to any category
- IS_GLOBAL - Checks whether the entity exists in the world's entity table
- IS_NUMBER -	Checks whether the entity's stored value is a number
- IS_STRING -	Checks whether the entity's stored value is a string
- IS_EMPTY - Checks whether the selected filter name is nil or an empty table

- Custom Filters:
You can register additional filters using AddCustomFilter

```lua
world:AddCustomFilter("IS_PLAYER")
```
You can also register custom filter functions:

```lua
world:AddCustomFilterFunction(function(world, name)
    world.Filters.IS_PLAYER = name == "Player"
end)
```
Custom filter functions receive the world and currently selected entity name

## Note: Custom filter functions should update the corresponding value in world.Filters.

# _Category Queries_
QueryCategoryFilter allows you to evaluate entities belonging to a category and collect those matching specified filter conditions

```lua
local results = world:QueryCategoryFilter("Characters", {
    IS_GLOBAL = true,
    IS_NUMBER = true
})
```
The returned table contains matching entity names and their corresponding filter results

- _Example_:

```lua
for entityName, filters in pairs(results) do
    print(entityName)

    for filterName, value in pairs(filters) do
        print(filterName, value)
    end
end
```
Only conditions explicitly provided in the filter list need to match

- _Example_:
A simple example combining entities, categories, and filters:

```lua
local ecs = require("ecs")

local world = ecs.new("GameWorld")

world:CreateEntity("Player", 100)
world:CreateEntity("Enemy", 50)

world:CreateCategory("Characters")

world:GetCategory("Characters").Player = true
world:GetCategory("Characters").Enemy = true

local results = world:QueryCategoryFilter("Characters", {
    IS_GLOBAL = true,
    IS_NUMBER = true
})

for name, filters in pairs(results) do
    print(name, filters.IS_GLOBAL, filters.IS_NUMBER)
end
```

# _Contributing_:
Contributions, suggestions, and bug reports are welcome d:

# License:
MIT License
