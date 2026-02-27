import { ConfigService } from '@nestjs/config';
export declare class RedisConfig {
    private configService;
    constructor(configService: ConfigService);
    getRedisConfig(): {
        host: string;
        port: number;
        password: string;
        db: number;
        retryDelayOnFailover: number;
        maxRetriesPerRequest: number;
        lazyConnect: boolean;
        keepAlive: number;
        enableReadyCheck: boolean;
        maxLoadingTimeout: number;
    };
}
