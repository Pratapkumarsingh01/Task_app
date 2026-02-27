import { SubscriptionPlan } from '../entities/restaurant.entity';
export declare class CreateRestaurantDto {
    name: string;
    description?: string;
    address: string;
    city?: string;
    state?: string;
    country?: string;
    postalCode?: string;
    phoneNumber?: string;
    email?: string;
    subscriptionPlan?: SubscriptionPlan;
}
