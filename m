Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202025;
	b=VMTH5HDJvVK0JtjMszD27gReUpg16/+NXZBb12Ie4Ymd7gzGcJJjXg2nGhgQtr66mPWw
	 kV0PZ3WGCLdUtcQPs8354kvgRJBqz3myvQQ3pMDxAj+W6ZGlgwbzGdX16VGYM5lfgM0JG
	 zgPJ9b59+OK9En7Ay5d/fHl6H+m6gBtdv+bNF5aI3J/u83G8hDYFUPymb8UINtRfyBM1o
	 hmBC3n8Gx5lbW57EDQIhhB+ACx+3KafDykDb9cb+ZgAnnSEAjUTuL9rAs+laWB3rUDLzy
	 AaPp1aaQk5X/hiWWeBAMzBV66PRqCofxnVuKW//16/cU+WgAGWWceFkDSIQiMFMCTEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202025;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=I6qDZGp2OToBWTypQ/gCsSH2p3ivgrl6kt8fcz/JwDo=;
	b=n6ViKyU+nBauNDsZDdWzr2nQCEaQFOgVroSkAUUtNABGWxqHMAV5e4OQfZWIXHjfViyo
	 txga32i2FHzhkUccBbtFr8tHgCt3eC+EPqCdIZ3M9YmaTtdTd/8XkwWXLGduzVqbXYoz4
	 eXMUR5KMmRXIpbuDRCDp2SPW+FpIJ1vDakjTvOZsToztXSPbzdWK4tdWROQg9Pl7hHN/Y
	 5qk6WGcp9gHOpuoJId4dMfrE+i5EHIus/9OMy3rpGnJnFj49MG0ZOpNQzNILEW/c/dg7H
	 4AT6dCh1ONpeuQmfIYJoZ04+TTm8vj1nSfxcRJXLzkwbklTBmJEUdOqq5nueVPS39Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b="Gwe/zMy6";
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F795606A322
	for <spacemit@lists.linux.dev>; Wed,  2 Dec 2026 09:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F795606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=Gwe/zMy6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796201920;
	bh=I6qDZGp2OToBWTypQ/gCsSH2p3ivgrl6kt8fcz/JwDo=;
	h=From:Subject:Date:Message-Id:MIME-Version:To;
	b=Gwe/zMy6ltGK1i5sTIUu3N/gqN4r3z2eHIVSHqteowFESubcCmBx/bht6zTyHSyEx
	 tozPDEi0879VVkVOxqwqyfgAp352nmruM/vbHEnz/mgf+Vd9QrXs0+O0028RUm+U0q
	 itioOmps3veG3eeSLM8pioz7y72bfW7bbhwwOqv8=
X-QQ-mid: esmtpgz15t1796201918ta6863074
X-QQ-Originating-IP: BG1eMRCFu6nRpZ2URvGWCymIJf4g+atzbJaw6ohgn7U=
Received: from [127.0.1.1] ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 16:58:36 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5375941305932136607
EX-QQ-RecipientCnt: 12
From: Peixin Xie <peixin.xie@linux.spacemit.com>
Subject: [PATCH 0/2] riscv: fix virt_addr_valid() linear mapping check
Date: Wed, 02 Dec 2026 16:58:35 +0800
Message-Id: <20261202-riscv-linearmapping-fix-v1-0-630be6b70a46@linux.spacemit.com>
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM3QrCMAxGX2Xk2kD3ow5fRXbRdemMaC2JjsHou
 y/qzQfng3M2UBImhUu1gdDCyq9kUB8qCDefZkKejKFxzam2QWENCz44kZenz5nTjJFX9Mdz7F0
 3jb1rwewsZPevfB3+rJ/xTuH9zUEpOzPX2K57AAAA
X-Change-ID: 20261202-riscv-linearmapping-fix-a57f804db803
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, Palmer Dabbelt <palmerdabbelt@google.com>, 
 Peixin Xie <peixin.xie@linux.spacemit.com>, Troy Mitchell <troy@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796201917; l=784;
 i=peixin.xie@linux.spacemit.com; s=20260727; h=from:subject:message-id;
 bh=ZiNkopFtMCagf2UWVhwl6dpEs2vX8bs+iiOUa588d5Y=;
 b=Bv6VQuk85JuKZCH4d+RdajphQ1mYj0hr62F0nNtpxtzSsJJqTHLNGBTj7fbtXJYXh6CCSfJvw
 i4ZgcAPWo2LCkXZ1EY1YK0U9gwo1i2u/oTDIMIXCGdRXAiIqCBKW9Ag
X-Developer-Key: i=peixin.xie@linux.spacemit.com; a=ed25519;
 pk=jczO0FmEQZBoClfXslkwCsHKDmSRchQ1hQr8W7yiiXg=
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MBLiphYx+6S9yHRyTuSZ8njgXPIyHSvigfDrMr5TZuFRIeunk4DfN3Zn
	eLiBxgmR04pEQUVTz/ZlwBokdYcyEAlTIgFdjcWYO0nHVWpaS1hKfBkFUzQzBd/db2MiVuD
	lnGrBb7tSK4RKToUwNgoldsCgFVDuzsSNvwLSP5+XfrF0b9g87hfbqUxbw6TgSC8BjW8w9S
	2yIV1fdQL6bnkFAOsgSlRdJp9adwy9e6rY6vRR1HB7So35f15bMmZErm1KP4BuLjHrLzBOe
	ozkfqns6vyzabiRNZy3epkWYKeb9SY64q1DglpDOW/YvM0RfbH0BosvxmdrUtIHOwsHmewN
	wbe2hOJr8xe4WeHMYPfTeXuK8NI3Z0o3i70b6TPiFDdh+0u6xQMsg1EqcscTd60RZJsLjin
	TYjjo/am4C6Pi5aD6dun54SEdxsSdXOl2qwUGT1zOK8Xg6sOvxtPSO0nTtc9tTB90L9V/C5
	yhKKcXX2c2oxVM1sKuQN0GpzsO4XKRrRnlkDgGG0dKghNpXaWPfte9j5oNOXGQT03VFacWD
	4rKJlCwN41meIS18jy+fsSnn3bB26eBpbi85qLS7glWpWUtr2/B8lCiNswfV9rIrs2f4kgb
	DUSKNixw2YuL9mfdsoN/WTCrcfQ58oEu0P+QTzITEFG71NFfPEG+8q7X5BSKyJ1yy3d+eqn
	O7c+FicBjtjDCk9FMzYKxa78CfzGUgmhd2Cm1Nakgpmiw18oSP/8dMs5/nhaMUEihCAm5aM
	HWF8X7Swl6yb9BsHhp5ZOZcrAG/kreiZaZwcsTzTrmxvF7jgf1Dg7arN3Vja4lKFnuBaSWF
	JEx2+toCT55UwE8zjfPNnbX4eEfFKA4h5a48mwxqP+wYzf3FrD2uetL+y6x0y3Wzi918FTO
	EgctF9I94HMW4IgdHskoDn0OA7SPB7mpiHA2bV96hKJLqqjh2/WR4tfucM1mmWa3d1LJ5fF
	/4f72FnHUCmY73DeKYtPBJa1BWoU352fzdDGUgWEUOeL3jAzt3Uvfr3ivjw4ey/W1/uJF2Q
	czgpw+vixG08OITo5OoJS6e0A5qKqum2ghwLkarKnykMGNc/3F6us/S2SUijtkjzlwEvR08
	u+D02ReEohzIykjxrxzEa+QjARiIf6wbqcKeBqap33mkCbiTtFOuanLm1DxJ5kiBFytmOKu
	fDCjnxkQKpdMaOw=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

virt_addr_valid() on RISC-V currently only checks `_addr >= PAGE_OFFSET`,
missing the upper bound of the linear mapping on 64-bit kernels.

Switch virt_addr_valid() to use is_linear_mapping(), and first fix an
overflow in is_linear_mapping() when CONFIG_MMU is disabled.

Signed-off-by: Peixin Xie <peixin.xie@linux.spacemit.com>
---
Peixin Xie (2):
      riscv: prevent overflow in is_linear_mapping when CONFIG_MMU is not enabled
      riscv: fix virt_addr_valid's linear mapping check

 arch/riscv/include/asm/page.h | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)
---
base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
change-id: 20261202-riscv-linearmapping-fix-a57f804db803

Best regards,
--  
Peixin Xie <peixin.xie@linux.spacemit.com>

