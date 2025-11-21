var perm = [841356];
for (var i = 1; i < 256; i += 1) {
	perm[i] = floor((((perm[i - 1] + i) + 427) * 537) mod 32767) //random_range(0, 32767);
}
//log(perm)