export interface Classroom {
    id: string
    owner_id: string
    classroom_name:string   
    description: string
    created_at : string
    theme: string
    read_mode: string
    items_count: number
    members_count: number
} 

export interface ClassroomMember {
    classroom_id: string
    user_id: string
    can_write: boolean
    invited_at : string
    display_name: string
} 
