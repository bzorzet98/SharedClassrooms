import type { Classroom } from '../types/classroom'
import { ClassroomCard } from './ClassroomCard'

const ClassroomList = ({classrooms} : {classrooms: Classroom[]}) => {
    // When we use map we don't have to forget the key, which is necessary always
    const classrooms_render = classrooms.map(
        (classroom_item) => {
            return(
                <li key={classroom_item.id}> 
                <ClassroomCard classroom={classroom_item}/> 
                </li>
            ) 
        }
    )
    
    return (
        <div>
            <ul>
                {classrooms_render}
            </ul>
        </div>
    )


}

export default ClassroomList