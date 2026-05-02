/*
  Warnings:

  - You are about to drop the column `parent_id` on the `Node` table. All the data in the column will be lost.
  - The primary key for the `UserDetails` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - You are about to drop the column `full_name` on the `UserDetails` table. All the data in the column will be lost.
  - You are about to drop the column `user_id` on the `UserDetails` table. All the data in the column will be lost.
  - You are about to drop the column `user_name` on the `UserDetails` table. All the data in the column will be lost.
  - A unique constraint covering the columns `[userName]` on the table `UserDetails` will be added. If there are existing duplicate values, this will fail.
  - Added the required column `ownerId` to the `Node` table without a default value. This is not possible if the table is not empty.
  - Added the required column `fullName` to the `UserDetails` table without a default value. This is not possible if the table is not empty.
  - Added the required column `userName` to the `UserDetails` table without a default value. This is not possible if the table is not empty.

*/
-- DropForeignKey
ALTER TABLE "Node" DROP CONSTRAINT "Node_parent_id_fkey";

-- DropIndex
DROP INDEX "UserDetails_user_name_key";

-- AlterTable
ALTER TABLE "Node" DROP COLUMN "parent_id",
ADD COLUMN     "ownerId" INTEGER NOT NULL,
ADD COLUMN     "parentId" INTEGER;

-- AlterTable
ALTER TABLE "UserDetails" DROP CONSTRAINT "UserDetails_pkey",
DROP COLUMN "full_name",
DROP COLUMN "user_id",
DROP COLUMN "user_name",
ADD COLUMN     "fullName" TEXT NOT NULL,
ADD COLUMN     "userId" SERIAL NOT NULL,
ADD COLUMN     "userName" TEXT NOT NULL,
ADD CONSTRAINT "UserDetails_pkey" PRIMARY KEY ("userId");

-- CreateIndex
CREATE UNIQUE INDEX "UserDetails_userName_key" ON "UserDetails"("userName");

-- AddForeignKey
ALTER TABLE "Node" ADD CONSTRAINT "Node_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "UserDetails"("userId") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Node" ADD CONSTRAINT "Node_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Node"("id") ON DELETE SET NULL ON UPDATE CASCADE;
