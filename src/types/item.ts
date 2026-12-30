type ItemType = 'board_text' | 'note' | 'image'

export interface Item {
    id: string
    classroom_id: string
    author_id:string   
    type: ItemType
    content : string
    x: number
    y: number
    size_preset: string
    style_preset: string
    created_at: string
    updated_at: string
    author_display_name: string
} 