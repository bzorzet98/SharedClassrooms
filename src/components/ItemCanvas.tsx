import type { Item } from '../types/item'
import { ItemCard } from './ItemCard'

const ItemCanvas = ({items} : {items: Item[]}) => {

    // When we use map we don't have to forget the key, which is necessary always
    const items_render = items.map(
        (item) => {
            return(
                <li key={item.id}> 
                <ItemCard item={item}/> 
                </li>
            ) 
        }
    )
    
    return (
        <div>
            <ul>
                {items_render}
            </ul>
        </div>
    )


}

export default ItemCanvas