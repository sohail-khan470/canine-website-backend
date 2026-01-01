-- CreateTable
CREATE TABLE `User` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(191) NOT NULL,
    `email` VARCHAR(191) NOT NULL,
    `password` VARCHAR(191) NOT NULL,
    `role` VARCHAR(191) NULL DEFAULT 'breeder',
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `User_email_key`(`email`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ActivityLog` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `activityDatetime` DATETIME(3) NULL,
    `userId` INTEGER NULL,
    `activityName` VARCHAR(191) NULL,
    `moduleId` INTEGER NULL,
    `userIp` VARCHAR(191) NULL,
    `userAgent` VARCHAR(191) NULL,
    `description` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Breed` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `groupId` INTEGER NULL,
    `breed` VARCHAR(191) NULL,
    `friendlyUrl` VARCHAR(191) NULL,
    `description` VARCHAR(191) NULL,
    `image` VARCHAR(191) NULL,
    `breedStandard` VARCHAR(191) NULL,
    `redirect` VARCHAR(191) NULL,
    `status` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `isDeleted` BOOLEAN NOT NULL DEFAULT false,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `City` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `countryId` INTEGER NOT NULL,
    `city` VARCHAR(191) NULL,
    `status` VARCHAR(191) NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Country` (
    `idCountry` INTEGER NOT NULL AUTO_INCREMENT,
    `countryCode` VARCHAR(191) NULL,
    `countryName` VARCHAR(191) NULL,
    `currencyCode` VARCHAR(191) NULL,
    `continent` VARCHAR(191) NULL,

    PRIMARY KEY (`idCountry`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Dog` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `showTitle` VARCHAR(191) NULL,
    `dogName` VARCHAR(191) NOT NULL,
    `friendlyUrl` VARCHAR(191) NULL,
    `kennel` VARCHAR(191) NULL,
    `breeder` VARCHAR(191) NULL,
    `breedId` INTEGER NULL,
    `sireId` INTEGER NULL,
    `damId` INTEGER NULL,
    `dob` DATETIME(3) NULL,
    `isDeath` BOOLEAN NOT NULL DEFAULT false,
    `deathDate` VARCHAR(191) NULL,
    `deathReason` VARCHAR(191) NULL,
    `isSold` BOOLEAN NOT NULL DEFAULT false,
    `soldDate` VARCHAR(191) NULL,
    `soldRemarks` VARCHAR(191) NULL,
    `soldTo` VARCHAR(191) NULL,
    `isLoan` BOOLEAN NOT NULL DEFAULT false,
    `loanDate` VARCHAR(191) NULL,
    `loanRemarks` VARCHAR(191) NULL,
    `loanTo` VARCHAR(191) NULL,
    `isTransfer` BOOLEAN NOT NULL DEFAULT false,
    `transferDate` VARCHAR(191) NULL,
    `transferRemarks` VARCHAR(191) NULL,
    `transferTo` VARCHAR(191) NULL,
    `CDN` BOOLEAN NULL DEFAULT false,
    `cdnDate` VARCHAR(191) NULL,
    `CNS` BOOLEAN NULL DEFAULT false,
    `cnsDate` VARCHAR(191) NULL,
    `cnsTo` VARCHAR(191) NULL,
    `cnsRemarks` VARCHAR(191) NULL,
    `sex` VARCHAR(191) NOT NULL,
    `achievements` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `status` VARCHAR(191) NULL,
    `countryId` INTEGER NULL,
    `cityId` INTEGER NULL,
    `categoryId` INTEGER NULL,
    `KP` VARCHAR(191) NULL,
    `location` VARCHAR(191) NULL,
    `microchipId` INTEGER NULL,
    `HD` VARCHAR(191) NULL,
    `ED` VARCHAR(191) NULL,
    `hair` VARCHAR(191) NULL,
    `color` VARCHAR(191) NULL,
    `chestDepth` VARCHAR(191) NULL,
    `chestCircumference` VARCHAR(191) NULL,
    `weight` VARCHAR(191) NULL,
    `virtuesAndFaults` VARCHAR(191) NULL,
    `breedingAdvice` VARCHAR(191) NULL,
    `miscellaneousComments` VARCHAR(191) NULL,
    `progenyTrainability` VARCHAR(191) NULL,

    UNIQUE INDEX `Dog_KP_key`(`KP`),
    UNIQUE INDEX `Dog_microchipId_key`(`microchipId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `DogImage` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `dogId` INTEGER NOT NULL,
    `image` VARCHAR(191) NOT NULL,
    `default` BOOLEAN NOT NULL DEFAULT false,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `DogOwner` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `dogId` INTEGER NOT NULL,
    `ownerId` INTEGER NOT NULL,
    `type` VARCHAR(191) NOT NULL,
    `dateFrom` DATETIME(3) NULL,
    `dateTo` DATETIME(3) NULL,
    `remarks` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Litter` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `ownerId` INTEGER NULL,
    `kennelId` INTEGER NULL,
    `breedId` INTEGER NOT NULL,
    `location` VARCHAR(191) NULL,
    `dob` DATETIME(3) NOT NULL,
    `matingDate` DATETIME(3) NOT NULL,
    `registeredDogs` INTEGER NULL,
    `noOfPuppies` INTEGER NOT NULL,
    `sireId` INTEGER NOT NULL,
    `damId` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `status` VARCHAR(191) NULL,
    `cityId` INTEGER NULL,
    `noOfFemale` INTEGER NULL,
    `noOfMale` INTEGER NULL,
    `noOfExpired` INTEGER NULL,
    `conditionOfDam` VARCHAR(191) NULL,
    `conditionOfPuppies` VARCHAR(191) NULL,
    `uniformFeature` VARCHAR(191) NULL,
    `Remarks` VARCHAR(191) NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `LitterDetail` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `litterId` INTEGER NOT NULL,
    `name` VARCHAR(191) NOT NULL,
    `location` VARCHAR(191) NULL,
    `sex` VARCHAR(191) NOT NULL,
    `color` VARCHAR(191) NULL,
    `hair` VARCHAR(191) NULL,
    `dnaTaken` BOOLEAN NOT NULL DEFAULT false,
    `microchipId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `KP` VARCHAR(191) NULL,
    `status` VARCHAR(191) NULL,
    `matingDate` VARCHAR(191) NULL,
    `dob` VARCHAR(191) NULL,

    UNIQUE INDEX `LitterDetail_KP_key`(`KP`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `StudCertificate` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `sireId` INTEGER NOT NULL,
    `damId` INTEGER NOT NULL,
    `breedId` INTEGER NOT NULL,
    `matingDate` DATETIME(3) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `status` VARCHAR(191) NULL,
    `isDeleted` BOOLEAN NOT NULL DEFAULT false,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Notification` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `description` VARCHAR(191) NOT NULL,
    `refId` INTEGER NOT NULL,
    `refModel` VARCHAR(191) NOT NULL,
    `reminder` VARCHAR(191) NOT NULL,
    `dismissTime` DATETIME(3) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `DogCategory` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(191) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Microchip` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `chipId` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `Microchip_chipId_key`(`chipId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `VaccinationRecord` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `age` VARCHAR(191) NULL,
    `vaccine` VARCHAR(191) NULL,
    `dueDate` DATETIME(3) NULL,
    `givenDate` DATETIME(3) NULL,
    `batchNo` VARCHAR(191) NULL,
    `vetSign` VARCHAR(191) NULL,
    `dogId` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `TrainingRecord` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `trainerName` VARCHAR(191) NOT NULL,
    `trainingStartedOn` DATETIME(3) NOT NULL,
    `trainingCompleted` DATETIME(3) NOT NULL,
    `trainingCategory` VARCHAR(191) NULL,
    `performance` VARCHAR(191) NULL,
    `intelligence` VARCHAR(191) NULL,
    `willingness` VARCHAR(191) NULL,
    `energy` VARCHAR(191) NULL,
    `sensitivity` VARCHAR(191) NULL,
    `aggression` VARCHAR(191) NULL,
    `dogId` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ProphylaxisRecord` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `date` DATETIME(3) NOT NULL,
    `prophylacticDrug` VARCHAR(191) NULL,
    `remarks` VARCHAR(191) NULL,
    `dogId` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `DewormingRecord` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `date` DATETIME(3) NOT NULL,
    `drug` VARCHAR(191) NULL,
    `sign` VARCHAR(191) NULL,
    `dogId` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `SicknessRecord` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `date` DATETIME(3) NOT NULL,
    `diseases` VARCHAR(191) NOT NULL,
    `treatment` VARCHAR(191) NOT NULL,
    `dogId` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `ActivityLog` ADD CONSTRAINT `ActivityLog_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `User`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `City` ADD CONSTRAINT `City_countryId_fkey` FOREIGN KEY (`countryId`) REFERENCES `Country`(`idCountry`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Dog` ADD CONSTRAINT `Dog_breedId_fkey` FOREIGN KEY (`breedId`) REFERENCES `Breed`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Dog` ADD CONSTRAINT `Dog_sireId_fkey` FOREIGN KEY (`sireId`) REFERENCES `Dog`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Dog` ADD CONSTRAINT `Dog_damId_fkey` FOREIGN KEY (`damId`) REFERENCES `Dog`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Dog` ADD CONSTRAINT `Dog_countryId_fkey` FOREIGN KEY (`countryId`) REFERENCES `Country`(`idCountry`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Dog` ADD CONSTRAINT `Dog_cityId_fkey` FOREIGN KEY (`cityId`) REFERENCES `City`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Dog` ADD CONSTRAINT `Dog_categoryId_fkey` FOREIGN KEY (`categoryId`) REFERENCES `DogCategory`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Dog` ADD CONSTRAINT `Dog_microchipId_fkey` FOREIGN KEY (`microchipId`) REFERENCES `Microchip`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DogImage` ADD CONSTRAINT `DogImage_dogId_fkey` FOREIGN KEY (`dogId`) REFERENCES `Dog`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DogOwner` ADD CONSTRAINT `DogOwner_dogId_fkey` FOREIGN KEY (`dogId`) REFERENCES `Dog`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Litter` ADD CONSTRAINT `Litter_sireId_fkey` FOREIGN KEY (`sireId`) REFERENCES `Dog`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Litter` ADD CONSTRAINT `Litter_damId_fkey` FOREIGN KEY (`damId`) REFERENCES `Dog`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Litter` ADD CONSTRAINT `Litter_cityId_fkey` FOREIGN KEY (`cityId`) REFERENCES `City`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Litter` ADD CONSTRAINT `Litter_breedId_fkey` FOREIGN KEY (`breedId`) REFERENCES `Breed`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `LitterDetail` ADD CONSTRAINT `LitterDetail_litterId_fkey` FOREIGN KEY (`litterId`) REFERENCES `Litter`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `LitterDetail` ADD CONSTRAINT `LitterDetail_microchipId_fkey` FOREIGN KEY (`microchipId`) REFERENCES `Microchip`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `StudCertificate` ADD CONSTRAINT `StudCertificate_sireId_fkey` FOREIGN KEY (`sireId`) REFERENCES `Dog`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `StudCertificate` ADD CONSTRAINT `StudCertificate_damId_fkey` FOREIGN KEY (`damId`) REFERENCES `Dog`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `StudCertificate` ADD CONSTRAINT `StudCertificate_breedId_fkey` FOREIGN KEY (`breedId`) REFERENCES `Breed`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `VaccinationRecord` ADD CONSTRAINT `VaccinationRecord_dogId_fkey` FOREIGN KEY (`dogId`) REFERENCES `Dog`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `TrainingRecord` ADD CONSTRAINT `TrainingRecord_dogId_fkey` FOREIGN KEY (`dogId`) REFERENCES `Dog`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ProphylaxisRecord` ADD CONSTRAINT `ProphylaxisRecord_dogId_fkey` FOREIGN KEY (`dogId`) REFERENCES `Dog`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DewormingRecord` ADD CONSTRAINT `DewormingRecord_dogId_fkey` FOREIGN KEY (`dogId`) REFERENCES `Dog`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SicknessRecord` ADD CONSTRAINT `SicknessRecord_dogId_fkey` FOREIGN KEY (`dogId`) REFERENCES `Dog`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
