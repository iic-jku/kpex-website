--[[
Copyright (C) 2024-2026 Martin Köhler and co-authors (martin.koehler@jku.at)

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
]]

-- Keep caption legend colors identical in HTML and PDF.
function Span(el)
    if not el.classes:includes('figure-legend') then return nil end
    local color = el.attributes.color
    if not color or not color:match('^%x%x%x%x%x%x$') then
        error('Figure legend requires a six-digit RGB hex color')
    end
    if FORMAT:match('latex') then
        local content = pandoc.List({pandoc.RawInline('latex', '\\textcolor[HTML]{' .. color .. '}{')})
        content:extend(el.content)
        content:insert(pandoc.RawInline('latex', '}'))
        return content
    end
    el.attributes.style = 'color: #' .. color .. ';'
    return el
end
