export interface User {
    id: string
    display_name: string
    birthday: Date | null
    created_at : string
} 

export interface UserLimits {
    user_id: string
    classrooms_owned: number  
    images_uploaded: number  
    items_posted: number  
    updated_at: string
}