Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201999;
	b=m4LLG4ZIcw4+0lLB57r6Ix0sA2sHPih4jd9HOxlr1pI3Z07bCysAcw9RugRAcAlNUPs8
	 gZyvKihxsBitd4mDxhqNn55X38MS17yDwRtINB5+BNd0BGhNpbcIlY+pa9Ii6V0ymnNBu
	 rxODqbpx5qYNLgvyEPUsnRJpnPE20kHLMq3LY5Dmg+gfBLXjHJXBFj8CNeVBhJXzGO6Xu
	 t94XFiOkXNkV/SkbpRmkW2iryB4k3GQHHJAhgIzs6VyIbmwwqveRhINShkx5U04DpjG4p
	 8K4uhn9smBM2hC9YCG4i3uEwE2txRTFMUdFbcVhXBBTCk54yRUrGADhqP7ZwyxoIMLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201999;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=YQChUJm+KaOhhqMR+Tv3LnmPVQjEBVvudR2f19XPUZs=;
	b=f7V8pDTt9QEm0xV1lKyu3ASYeKHTTIpM2N5cvmTnXpauhcQyABGDin6IlfCnaG2o3Y/X
	 /2PD6n/YpWzgvzWT8jWYUV295A9n/D1B7sTSVFWmL4IpjEJGgsnRg+bycxVlIy0IG1KAt
	 8lNik+SL9OC/+GqgT7QsdLtOKN0FHZEsdv2oOl1ohdvldRvepGw5N2tvrIHUh83UDhMfd
	 UJB9LjseFLBgpuhtQGhG/a3wrh6jH6gwb5OAl6/vuKlwOuu5G2Y6x5yX9EA0/tCo4Zz8J
	 VLFwfTa/puE6WA9q6cBBz7qXD4FQ4MwlrwroVKCIoREv+9uTE2iDP95SGym4dH3V/PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b="E7TIq+k/";
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865CF606A31A
	for <spacemit@lists.linux.dev>; Wed,  2 Dec 2026 08:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 865CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=E7TIq+k/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796201925;
	bh=YQChUJm+KaOhhqMR+Tv3LnmPVQjEBVvudR2f19XPUZs=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=E7TIq+k/l21dx5ZyvmAwjswiRnfscWtFIi4hCPdtSVZnogVOsZyq3iDNf2W959q9o
	 bwFWFQ05QHc0uZqg/cutVjxKHR1DhVx1DRnDYd8S1ezaVwtse3AsBHDPdrrKgbUcEA
	 /Glm5QamuX63c+YLz6fNe1UQ7eKRSfr+QTeHEECQ=
X-QQ-mid: esmtpgz15t1796201923tf7d35173
X-QQ-Originating-IP: M9V6H6y9eeOM9xE1tPN8/atPTN0p8UiT3KE4nrW/qM0=
Received: from [127.0.1.1] ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 16:58:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 17143412160931693192
EX-QQ-RecipientCnt: 12
From: Peixin Xie <peixin.xie@linux.spacemit.com>
Date: Wed, 02 Dec 2026 16:58:37 +0800
Subject: [PATCH 2/2] riscv: fix virt_addr_valid's linear mapping check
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
Message-Id: <20261202-riscv-linearmapping-fix-v1-2-630be6b70a46@linux.spacemit.com>
References: <20261202-riscv-linearmapping-fix-v1-0-630be6b70a46@linux.spacemit.com>
In-Reply-To: <20261202-riscv-linearmapping-fix-v1-0-630be6b70a46@linux.spacemit.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, Palmer Dabbelt <palmerdabbelt@google.com>, 
 Peixin Xie <peixin.xie@linux.spacemit.com>, Troy Mitchell <troy@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796201917; l=1538;
 i=peixin.xie@linux.spacemit.com; s=20260727; h=from:subject:message-id;
 bh=CpUPcEa4bQrN5G7mlamZm+PLU04TjRXhzC2zem3uOs4=;
 b=iqTUyxicwAfIMgs1m47HrjI12ZsdfAhbPRINj3AJhxJf5W4zOtm2f+wT7NT5TR0oOx/gMYAIq
 Go0J72vL4RPB2wGCleZkKCiy94+l+/fQrHl/sUBJBMxh+IHxvdC9lQd
X-Developer-Key: i=peixin.xie@linux.spacemit.com; a=ed25519;
 pk=jczO0FmEQZBoClfXslkwCsHKDmSRchQ1hQr8W7yiiXg=
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: M0ZMWCe4fs0C29jvEaPz6/FH7IAqBqGla9xzEwhtjCaf7Z6u7xjHzr3a
	VcdIzwffggCO43+SBSTY9BkbSVg8xHnxa+62uDo9yuXvYyZXs/n87O7SrBqsqtMop6kwYMO
	K4TmDBrM98ySLmXw5pUpkabLuitrEc3W3J5ZYZwTAaainUGZRH5rIdA4zlAPJLH4rf6wbxj
	WgtAQ7ZI7jvX/00olGYhrme8ZyQfXGAzQO6ky0pVrSbmW8XWXjVpd+nbm7rWdmaYnGoHYhq
	XeEuBSkR6gdvgjWShC0180thQ8Gb1L8SiOtepZCFVs/H74fNLcxxjuY3a1t/7Huh1flA6AB
	9fmVrlpIEoqxTEpb4kwfAIBnjQrIEt5B4O4KxT70+yBV74wdVWMekhs0Gb14yu9nxHT5iQP
	ZJfebR8gwBQH7Vz3feO2OxdbJTXlIFwYZ4k9hphf7dS1mGPOz1t6cIYmaUBsqzSocmrU7Xf
	c8dDM5Icrcn/pcGfIrg58+bMkBGp/luW2iC0XbkPYurXr+3LSE/UHilL9ilyIik1ewhv22W
	lxD1Jz0wUKGd+rSpUnRCpuXQa2HsBDfpBVUHQhzPu1Ix+WievneRmQKDSvYYws7FAuC57b+
	A6EL8RUJZsjS4tVl7G5H5auj4jytWUrZK1QHx5uNd3s/3xpa2YTUGRJelz3cW6N74ntwoe5
	evw3m/fybFZC/zG6S6T5bfu+dGv5cVWEbk1Cm2nXsEXoWAjDjriHt4Zh566BnPIjYZrgGo1
	aeaGN4zVhPfnWPQhN2Wbv2ixKuYfanuFFSbxDLK6BTgppS9lRWGgoJDl6LTJxIMoJFA+920
	+Pi26RgtDT1TnfnG1IEfSi9FHpI07osCYQPoOF44hD5YXxKXBNN/qqOD6TKopg0gSBqWKg1
	q9dqAnjGB59oK5fjmrjFmWyHuCjgMt7yMHeZ25GJVlQRJTg5SrbhwCxo93ZneYEyTuKNkTf
	aP2dLmIWwVK5bJzWtloWbglxizaS/9w/vQV6HvHG3r9nDjXdkOodridhTzCk/tiLw+jczX8
	W+5SYlpkgdWz6MG/RWOlBqHk65qukGO8VGSAa3yl3QTfUU2SPn2ZGhXjcRW/XDGxtwgLufw
	pfYiMoZw3rmnM6MdTmnjNKalm0rgJRMlnCEfxhUMerI5Otyyd/bxLOmdoX37Gx7Zg69pTr4
	CmKHMF2l5pBEbKQQ9DQSw0N+k57vGMrN26PP
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

virt_addr_valid() is supposed to check whether a virtual address belongs
to the linear mapping and has a valid backing page. Currently it only
checks `_addr >= PAGE_OFFSET`, which misses the upper bound on 64-bit
kernels and lets addresses above the linear mapping (such as KASAN,
modules, or kernel image) fall through to virt_to_pfn().

Use is_linear_mapping() in virt_addr_valid() instead, and move the macro
inside the #ifndef __ASSEMBLER__ block.

Fixes: 2bfc6cd81bd1 ("riscv: Move kernel mapping outside of linear mapping")
Co-developed-by: Troy Mitchell <troy@kernel.org>
Signed-off-by: Troy Mitchell <troy@kernel.org>
Signed-off-by: Peixin Xie <peixin.xie@linux.spacemit.com>
---
 arch/riscv/include/asm/page.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/include/asm/page.h b/arch/riscv/include/asm/page.h
index af84b9fabadb..524620bb8474 100644
--- a/arch/riscv/include/asm/page.h
+++ b/arch/riscv/include/asm/page.h
@@ -167,13 +167,13 @@ static __always_inline void *pfn_to_kaddr(unsigned long pfn)
 	return __va(pfn << PAGE_SHIFT);
 }
 
-#endif /* __ASSEMBLER__ */
-
 #define virt_addr_valid(vaddr)	({						\
 	unsigned long _addr = (unsigned long)vaddr;				\
-	(unsigned long)(_addr) >= PAGE_OFFSET && pfn_valid(virt_to_pfn(_addr));	\
+	is_linear_mapping(_addr) && pfn_valid(virt_to_pfn(_addr));		\
 })
 
+#endif /* __ASSEMBLER__ */
+
 #define VMA_DATA_DEFAULT_FLAGS	VMA_DATA_FLAGS_NON_EXEC
 
 #include <asm-generic/memory_model.h>

-- 
2.34.1

