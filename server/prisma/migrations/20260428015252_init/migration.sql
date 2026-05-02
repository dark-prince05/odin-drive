-- CreateTable
CREATE TABLE "UserDetails" (
    "user_id" SERIAL NOT NULL,
    "user_name" TEXT NOT NULL,
    "full_name" TEXT NOT NULL,
    "password" TEXT NOT NULL,

    CONSTRAINT "UserDetails_pkey" PRIMARY KEY ("user_id")
);

-- CreateTable
CREATE TABLE "Node" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "parent_id" INTEGER,
    "filepath" TEXT,
    "size" INTEGER,
    "mimetype" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Node_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "UserDetails_user_name_key" ON "UserDetails"("user_name");

-- AddForeignKey
ALTER TABLE "Node" ADD CONSTRAINT "Node_parent_id_fkey" FOREIGN KEY ("parent_id") REFERENCES "Node"("id") ON DELETE SET NULL ON UPDATE CASCADE;
