import type { Item } from '../types/item'

const ItemCard = ({item}:{item: Item}) => {
    return (
        <div>
        <p> id: {item.id} | 
            classroom_id: {item.classroom_id}|
            author_id: {item.author_id} | 
            type:{item.type} | 
            content: {item.content}</p>
        </div>
    )

} 

export {ItemCard}