import type { ChangeEventHandler } from 'react'

const SearchBar = ({searchQuery, handleSearchQuery}: {searchQuery: string, handleSearchQuery: ChangeEventHandler<HTMLInputElement>} ) => {
  return (
      <div>
        <input value={searchQuery} onChange={handleSearchQuery}/>
      </div>
    )
  }

export default SearchBar