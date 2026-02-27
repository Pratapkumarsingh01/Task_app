import { RestaurantsService } from './restaurants.service';
import { CreateRestaurantDto } from './dto/create-restaurant.dto';
import { UpdateRestaurantDto } from './dto/update-restaurant.dto';
export declare class RestaurantsController {
    private readonly restaurantsService;
    constructor(restaurantsService: RestaurantsService);
    create(createRestaurantDto: CreateRestaurantDto): Promise<import("./entities/restaurant.entity").Restaurant>;
    findAll(): Promise<import("./entities/restaurant.entity").Restaurant[]>;
    findOne(id: string): Promise<import("./entities/restaurant.entity").Restaurant>;
    update(id: string, updateRestaurantDto: UpdateRestaurantDto): Promise<import("./entities/restaurant.entity").Restaurant>;
    remove(id: string): Promise<void>;
}
