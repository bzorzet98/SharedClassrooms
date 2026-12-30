import ItemCanvas from '../../components/ItemCanvas'  // ✅ default import
import SearchBar from '../../components/SearchBar'  // ✅ default import
import type { Classroom } from '../../types/classroom'
import type { Item } from '../../types/item'

import { useState  } from 'react'
import type { ChangeEvent } from 'react'


const ClassroomPage = () => {
    // Here in the dashboard we need the information about the owned classrooms and the shared with the user classrooms separated
    const actual_classroom: Classroom = {
        id: '1',
        owner_id: '123',
        classroom_name: 'Math 101',
        description: 'Introduction to Math',
        created_at: '2026-01-01',
        theme: 'chalkboard',
        read_mode: 'registered_only',
        items_count: 5,
        members_count: 10
    }

    // List of items
    const available_items : Item[] = [
        {
            id: '1',
            classroom_id: '101',
            author_id:'8123981',
            type: 'board_text',
            content : 'Hello World',
            x: 0.1,
            y: 0.4,
            size_preset: 'small',
            style_preset: 'chalk',
            created_at: '2026-01-01',
            updated_at: '2026-01-01',
            author_display_name: 'bzor',
        },
        {
            id: '5',
            classroom_id: '101',
            author_id:'45645645',
            type: 'note',
            content : 'Hello World 2 ',
            x: 0.1,
            y: 0.4,
            size_preset: 'small',
            style_preset: 'chalk',
            created_at: '2026-01-01',
            updated_at: '2026-01-01',
            author_display_name: 'bzor',
        },
    ]

    // To implement the search bar we need a state and a handler for the searchbar
    const [searchItem, setSearchItem] = useState('')

    // In future steps we need a more sophisticathed filtering
    const filtered_items = searchItem === ''
                                ? available_items
                                : available_items.filter(c => 
                                    c.content.toLowerCase().includes(searchItem.toLowerCase())
                                    )


    const handleSearchItem = (event: ChangeEvent<HTMLInputElement>) => {
        setSearchItem(event.target.value)
    }

    return (
    <div>
        <h1>{actual_classroom.classroom_name}</h1>
        <p>{actual_classroom.description}</p>
        <SearchBar searchQuery={searchItem} handleSearchQuery={handleSearchItem}/>
        <ItemCanvas items={filtered_items} />
    </div>
    )
}

export default ClassroomPage
