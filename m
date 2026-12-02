Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202028;
	b=aC9uicpY274o9zArCKISlhu7qRlEJkENGHThsU9/dt9jGMplDtq4wWJabUfpudepFIWV
	 6uHlRvbmtq420lUK0EebPOoVz/G9Gl1cWftX06uLtsJm+orXrj/m17u1A/xcsjCoLmjJh
	 XWZyc9stW7RzscKqbYtWQnSzl8kWtFoLhU0xdHwGYsn9f0SJvxlgfk0h4PpOwWQ3uU5In
	 3PvURYeWZ45ZikuqtoSpjnwPgIhgt0X75mDH3CJeGx3G5Kd2yzY6Art0ZCgI1JKlEJ/Er
	 FRJTbCz6qsN6dbyUtnomLnoQDUBxoZn4ygVH/IU/uo0Ga94M/cLFxuDCJFu1FD5Z/Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202028;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=C5cPZf5Vm8X6IpiFsxbtkvTuOAq1KRwFhIzNnrLzSeQ=;
	b=rts3pT7wIggSzjP6B8nDyN02+djKvyL+jpVg6b7etSQAHhzKrbdBTGJXsJqnGxA3RWYX
	 7hAultuDvFx+C+6qWT6MtJQFZkebTttOfJTrNprB0OSu9OW6bQ9MKiG4rRGpc5FokTJP8
	 lchw30OZgmIQqmsdKVr8+AR6mIutZid/CRlNDs2MCyuptA4BKaYqwyZtvmtw8CQvGKvSE
	 oecxs9rAAUl/YGDesgJs772AtpWW5fSK4BNP1HKQBvaossMrAhfqiRTrfBco42yKinVu3
	 IloNj8J8dpNOK6awnwNu/6RdAIRdwk/OjJ8VNib/l/wznUkH5RrtJqETJEfOIBt5PnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=EzIxfVqm;
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B65606A32A
	for <spacemit@lists.linux.dev>; Wed,  2 Dec 2026 09:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B65606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=EzIxfVqm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796201922;
	bh=C5cPZf5Vm8X6IpiFsxbtkvTuOAq1KRwFhIzNnrLzSeQ=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=EzIxfVqmDiHUrU0Vu+t5CCj2gyJ6Cyq56EyWS3KwUuCTYSqhuhZHepp9MLAur+7dI
	 M0gHE4naqewA55MmOuuR1pnqSR5veEd54euizCDtlkQwgSuAjbnY/pxi1NnPOQGVEy
	 TABbU+WVvTm8p1dp+5KyCKbEP07TkiyfZxMinfws=
X-QQ-mid: esmtpgz15t1796201921t02aa33b0
X-QQ-Originating-IP: mt7gM2YROh0x3xtZHkZg97A+yEx8MZ4T7V61HMdNmXk=
Received: from [127.0.1.1] ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 16:58:40 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9783400709629357760
EX-QQ-RecipientCnt: 12
From: Peixin Xie <peixin.xie@linux.spacemit.com>
Date: Wed, 02 Dec 2026 16:58:36 +0800
Subject: [PATCH 1/2] riscv: prevent overflow in is_linear_mapping when
 CONFIG_MMU is not enabled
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
Message-Id: <20261202-riscv-linearmapping-fix-v1-1-630be6b70a46@linux.spacemit.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796201917; l=1386;
 i=peixin.xie@linux.spacemit.com; s=20260727; h=from:subject:message-id;
 bh=qO1oAV9FhYXCnaPD8p7y07KTypqcPLppvJh7YqVcGC0=;
 b=9pbE7zKOqYUUjpLchCNMQN/SbpUaC3JhXHegcUUl+5NzOVHXfXplKJCPhM97QWxJ+24mT6yaG
 FaIQ9I/ZWypDEPXWya6N0x+7VwUhKkgYQVdEeg2/ONFOmJf0CjlnSJt
X-Developer-Key: i=peixin.xie@linux.spacemit.com; a=ed25519;
 pk=jczO0FmEQZBoClfXslkwCsHKDmSRchQ1hQr8W7yiiXg=
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OSeVNIZH0gO3yGPJr7ttjG8AAM3U979RCiwkYB7slJ1Ey7eoGcaM6yGU
	j7t0jdRxztwkxm24q6jQGd+cexVtm/rxHYbkUOQD/oeUGQM5e6Hrc44+6hHRk0LUVizysoB
	P4K4dDVxE5ptVZUuSXds7+nixhS6VVWncVLA5E5r7xGYdgIhtVbheRYCW8xkOIAa99YHblg
	LME7cvastleCQ/u5blrIyWrrmAfJ8CpAHGsY40z1e5k3UbmWUFROyVRme/uP4ktVhcI5Zy9
	PpE56ycwu/CVLiGmq/zPQcMY+6rNARDy3bffVtWGnOoUwFJhevz6GwAvmGn0P8i8p6+hIR0
	tARWqS4wxjW480x6IelvyNbQHWlMLaIBgRw6N6S84hhaefvoE18cao9H1XZfTB0HUHH+Mln
	M2px8MgBCrfAlSxCX2WHYkKHOW4zPEpTsddVHvEdl3RX2U9S5KpHs4CGGlo4r/L8yOoDXoQ
	+6D9p1PYA3L7v7YXHYRZ4jgouPtiD7xt24i391Y+FvvqN3Xmjy+cYHqMvWsB+r+3KGQ3FTq
	gLJ9pVHI3JO18fp/6HqYWRE8aW/kXAbskBjJQAFpmJhZ1IoBwFFlyYccyQ7pfn3sHtrSKUe
	2PLkq6j3E1HS4xpxMLW1fc1oYo/EX8cT4lOYdPnnDNym/gDXbgV4L+vVEBMkngXKMARogej
	WKh4v1ElTWqZ4M0eefYl4A1RdTvaGlGUm4nZ0UofZbOLlI+tUplvg7UfHa62T8pzDawVJ3s
	9gM59CoDjTYP3BnCI+CtyPiWk8fvoHj06gAbzZaIjtMMYluGHFRfCsSd4Y4wItwvZSrmwyH
	s7Abnh5xMUMxUTkmBYIbNx1zrznE2Y4i0YELd/2469akcjcy1agRIa3LzDdmkOygU/CwqzM
	SJBL2ggR2nqW1zTA+ALxIzLJFdU6Bt7ibl0erKcsQ+ByUArJZoxTVz3I5IG/P8BY4Ev0d2d
	5dAXaNp+7lPmkXSyVJKypCnIZW4PTDFurlnLRrwrkEC5XsLRD2Wv4FOHEJcUE3mYBxOnmFl
	QUtB9tVeYQzUapIGcpMc5tXSG6qGHQ3JXsz/AE5jL+J0Y74jyRsY8GnnT1PHF+o/fNrSMUs
	WiHSvlFh2nqiYbvU7x1ghZPdtvk70fQf18d1CeuD9eQorS/LizlZDsssj9PFn78/A==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

When CONFIG_MMU is disabled, KERN_VIRT_SIZE is defined as (UL(-1)) and
PAGE_OFFSET is phys_ram_base, so PAGE_OFFSET + KERN_VIRT_SIZE overflows
and causes is_linear_mapping() to always return false on 64-bit NOMMU.

Skip the upper bound check with !IS_ENABLED(CONFIG_MMU) to prevent the
overflow.

Fixes: 8b274f223895 ("riscv: Fix is_linear_mapping with recent move of KASAN region")
Co-developed-by: Troy Mitchell <troy@kernel.org>
Signed-off-by: Troy Mitchell <troy@kernel.org>
Signed-off-by: Peixin Xie <peixin.xie@linux.spacemit.com>
---
 arch/riscv/include/asm/page.h | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/include/asm/page.h b/arch/riscv/include/asm/page.h
index b4bbae55e931..af84b9fabadb 100644
--- a/arch/riscv/include/asm/page.h
+++ b/arch/riscv/include/asm/page.h
@@ -106,7 +106,9 @@ extern unsigned long vmemmap_start_pfn;
 	((x) >= kernel_map.virt_addr && (x) < (kernel_map.virt_addr + kernel_map.size))
 
 #define is_linear_mapping(x)	\
-	((x) >= PAGE_OFFSET && (!IS_ENABLED(CONFIG_64BIT) || (x) < PAGE_OFFSET + KERN_VIRT_SIZE))
+	((x) >= PAGE_OFFSET && (!IS_ENABLED(CONFIG_64BIT) ||	\
+		!IS_ENABLED(CONFIG_MMU) ||			\
+		(x) < PAGE_OFFSET + KERN_VIRT_SIZE))
 
 #ifndef CONFIG_DEBUG_VIRTUAL
 #define linear_mapping_pa_to_va(x)	((void *)((unsigned long)(x) + kernel_map.va_pa_offset))

-- 
2.34.1

