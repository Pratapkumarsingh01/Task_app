import { User } from '../../users/entities/user.entity';
import { Task } from '../../tasks/entities/task.entity';
export declare enum RestaurantStatus {
    ACTIVE = "active",
    INACTIVE = "inactive",
    SUSPENDED = "suspended"
}
export declare enum SubscriptionPlan {
    BASIC = "basic",
    PRO = "pro",
    ENTERPRISE = "enterprise"
}
export declare class Restaurant {
    id: string;
    name: string;
    description: string;
    address: string;
    city: string;
    state: string;
    country: string;
    postalCode: string;
    phoneNumber: string;
    email: string;
    website: string;
    logoUrl: string;
    status: RestaurantStatus;
    subscriptionPlan: SubscriptionPlan;
    subscriptionExpiresAt: Date;
    maxUsers: number;
    isActive: boolean;
    settings: {
        timezone: string;
        currency: string;
        language: string;
        businessHours: {
            monday: {
                open: string;
                close: string;
            };
            tuesday: {
                open: string;
                close: string;
            };
            wednesday: {
                open: string;
                close: string;
            };
            thursday: {
                open: string;
                close: string;
            };
            friday: {
                open: string;
                close: string;
            };
            saturday: {
                open: string;
                close: string;
            };
            sunday: {
                open: string;
                close: string;
            };
        };
    };
    users: User[];
    tasks: Task[];
    nameLower: string;
    createdAt: Date;
    updatedAt: Date;
}
