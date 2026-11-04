//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by Fernflower decompiler)
//

import java.util.ArrayList;

public class Main {
    public Main() {
    }

    public static void main(String[] args) {
        ArrayList<Walk> walks = new ArrayList();
       //walk 1
        walks.add(new Walk(45, "moderate", 4, "pavement and grass", 2));
        //walk 2
        walks.add(new Walk(63,"slow and moderate", 12, "pavement", 2));
        //walk 3
        walks.add(new Walk(15, "fast",2, "pavement", 0));
        //walk 4
        walks.add(new Walk(20,"fast", 3, "pavement and carpet", 1));
        //walk 5
        walks.add(new Walk(67, "moderate",8,"pavement and grass", 3));
        //walk 6
        walks.add(new Walk(67, "moderate", 8, "pavement and grass", 3));
        //walk 7
        walks.add(new Walk(42, "fast", 11, "grass", 1));
        //walk 8
        walks.add(new Walk(28, "slow", 2, "pavement", 0));
        //walk 9
        walks.add(new Walk(55, "moderate", 6, "gravel", 2));
        //walk 10
        walks.add(new Walk(73, "fast", 14, "pavement and grass", 1));
        //walk 11
        walks.add(new Walk(35, "slow", 4, "pavement", 1));
        //walk 12
        walks.add(new Walk(81, "moderate", 10, "grass", 4));
        //walk 13
        walks.add(new Walk(24, "fast", 5, "pavement", 0));
        //walk 14
        walks.add(new Walk(63, "moderate", 9, "gravel", 2));
        //walk 15
        walks.add(new Walk(48, "slow", 3, "pavement and grass", 1));
        //walk 16
        walks.add(new Walk(92, "fast", 15, "grass", 3));
        //walk 17
        walks.add(new Walk(31, "moderate", 4, "pavement", 0));
        //walk 18
        walks.add(new Walk(76, "fast", 12, "gravel", 2));
        //walk 19
        walks.add(new Walk(39, "slow", 1, "pavement", 1));
        //walk 20
        walks.add(new Walk(58, "moderate", 7, "grass", 2));
        //walk 21
        walks.add(new Walk(45, "fast", 8, "pavement and grass", 0));
        //walk 22
        walks.add(new Walk(70, "moderate", 11, "gravel", 3));
        //walk 23
        walks.add(new Walk(21, "slow", 2, "pavement", 0));
        //walk 24
        walks.add(new Walk(83, "fast", 13, "grass", 2));
        //walk 25
        walks.add(new Walk(52, "moderate", 5, "pavement and grass", 1));
        //walk 26
        walks.add(new Walk(61, "fast", 9, "gravel", 2));
        //walk 27
        walks.add(new Walk(27, "slow", 3, "pavement", 0));
        //walk 28
        walks.add(new Walk(88, "moderate", 12, "grass", 4));
        //walk 29
        walks.add(new Walk(46, "fast", 7, "pavement and grass", 1));
        //walk 30
        walks.add(new Walk(34, "moderate", 4, "pavement", 0));
        //walk 31
        walks.add(new Walk(79, "fast", 16, "gravel", 3));
        //walk 32
        walks.add(new Walk(53, "slow", 5, "grass", 1));
        //walk 33
        walks.add(new Walk(66, "moderate", 10, "pavement and grass", 2));
        //walk 34
        walks.add(new Walk(29, "fast", 6, "pavement", 0));
        //walk 35
        walks.add(new Walk(95, "moderate", 14, "grass", 5));
        //walk 36
        walks.add(new Walk(57, "moderate", 8, "gravel", 2));
        //walk 37
        walks.add(new Walk(33, "slow", 4, "pavement", 1));
        //walk 38
        walks.add(new Walk(84, "fast", 15, "pavement and grass", 4));
        //walk 39
        walks.add(new Walk(49, "moderate", 6, "grass", 1));
        //walk 40
        walks.add(new Walk(23, "slow", 1, "pavement", 0));
        //walk 41
        walks.add(new Walk(75, "fast", 13, "gravel", 2));
        //walk 42
        walks.add(new Walk(41, "moderate", 5, "pavement and grass", 1));
        //walk 43
        walks.add(new Walk(19, "slow", 2, "grass", 0));
        //walk 44
        walks.add(new Walk(62, "fast", 10, "pavement", 2));
        //walk 45
        walks.add(new Walk(54, "moderate", 7, "gravel", 1));
        //walk 46
        walks.add(new Walk(36, "slow", 3, "pavement and grass", 1));
        //walk 47
        walks.add(new Walk(91, "fast", 17, "grass", 4));
        //walk 48
        walks.add(new Walk(47, "moderate", 6, "pavement", 2));
        //walk 49
        walks.add(new Walk(25, "slow", 2, "gravel", 0));
        //walk 50
        walks.add(new Walk(69, "fast", 11, "pavement and grass", 3));
        //walk 51
        walks.add(new Walk(58, "moderate", 8, "grass", 1));
        //walk 52
        walks.add(new Walk(32, "slow", 4, "pavement", 0));

        for (Walk walk : walks) {
            System.out.println("Duration: " + walk.duration);
            System.out.println("Pace: " + walk.pace);
            System.out.println("Turns: " + walk.turns);
            System.out.println("Surface: " + walk.surface);
            System.out.println("Breaks: " + walk.breaks);

            System.out.println("-------------------");
        }
    }
}

