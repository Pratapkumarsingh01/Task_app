import { Repository } from 'typeorm';
import { Restaurant } from './entities/restaurant.entity';
export declare class RestaurantsService {
    private restaurantsRepository;
    constructor(restaurantsRepository: Repository<Restaurant>);
    create(createRestaurantDto: any): Promise<Restaurant>;
    findAll(): Promise<Restaurant[]>;
    findOne(id: string): Promise<Restaurant | null>;
    update(id: string, updateRestaurantDto: any): Promise<Restaurant>;
    remove(id: string): Promise<void>;
}
