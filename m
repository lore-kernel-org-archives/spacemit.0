Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269017;
	b=ehdA9Pjml6//986zLG/MeQgfgHMpmzX+0PF0qo3B7/57GipIHsoY3e7LK37PgQ/RuKH3
	 zAtiaHV1OAfh0GuGqZ9wC6woBtj5j/mrHkNOmfvp1GWS8LAKGGUFOhtoRlgzp0Gr+4MVU
	 bvP/kCT71Ei8b5YOzYEjLF7JkYMU4rYkUA2WkTcTrEjIxXNeNa620mzUcvr88r2BhDOwb
	 YZBNGT+4dXTQTCvU8DstODAu/zPL+PFDiiLR4RPTbnYV4YylMW0EVzj71qeDarYPhmzlx
	 ChuqdGZdyCRLnZ5/bjWBcMDB+gD4RZh5UHtlnsvCNRR23i8SNWcVRfsehrc1jJ7BdAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=kNOFwolOxzfiZgvZdUJ4tJcdtuOuyBC2s9wrZ3z5eTM=;
	b=RbWG7+0rtnL35zW2Y8dfEDqMq7rOt72BqjIp1nqVoxiVoBRoHhmFMH0PK3fPmP8ml/Sa
	 JCP873fo8oF2NBcwlIEbBKcU0WrckFbh3AG1/VD78sQyK+iSO3obng5heKe4IdO/rtN6f
	 aajRc6+WYV4MJoNIH/Oap6+TYsaDlOLQ/emMMGrjV365OSFAMrIxu22hNjHF0p4V4Q2fw
	 511BwiCEXoYUQ2N/eWF/Q87jlOqjYCrRjFJBRWaWJO6U7G94P5Kp9mygt1xZtWRitT4xA
	 uTqqmxmIJVSjaP36rGXXHHy8UHwbAVvbgdicYfCkv6T3Lr1eJi4L6WFq73m4h0izDsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unJmuTKU;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48770606A322
	for <spacemit@lists.linux.dev>; Thu,  3 Dec 2026 03:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48770606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unJmuTKU
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd69954c755so10054047a12.3
        for <spacemit@lists.linux.dev>; Wed, 02 Dec 2026 19:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269016; x=1796873816; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kNOFwolOxzfiZgvZdUJ4tJcdtuOuyBC2s9wrZ3z5eTM=;
        b=unJmuTKUmOn3453F6y/bDjVp2BQhfFt2oAeEEYEgUK+mSC0hG8NV5IHThinQywoM48
         8kJx9RqqQ2vYIH3rRQB2WtIMpi6uJhZM23VFjc/PeL3ykzzd90cpNbQOE0SasTAO+BGa
         kKJWi97TbI9aY8aXNmsW0DM7u2wpiQSQbyQ/NdAD5OxpXXbpY0JiECasbI27LwW62XQB
         4NelXUb2r9kljbdcep4+JK8bdgLjHHheH8atseM2lhz7O0tI0XIwVqqINbZjpI1DNI8P
         zekaJLxba0fwJ5XJUdBbLwVydYQm+CPXjyxc1FaTJr55Lx+Jwj8Q6U4/WP1enE3hzPnw
         zaUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269016; x=1796873816;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNOFwolOxzfiZgvZdUJ4tJcdtuOuyBC2s9wrZ3z5eTM=;
        b=ztmaKDj0LWMWRhzi2qRSUlLQAlpRfngSLP+ioSjB1IYW3Vx4/v3bJ4KTmZC63XFbmp
         p0XGrRVebcAvc8HUCKiUJFV2sQou26WBVD6OZEmtlfisD1dWDeoLL4cSWqV2yfGmnDMb
         qgsU2/kBmSVVWXgpQOjpWMsZr8jNTuLVVKFle48UkGEWFdG4uRAEJQfxd1QjsNBHxtTZ
         1i5X7+hzo1Dlxm2n/tNqOnvhqSNjj0eZ1OZMUxCU3mAdqEpDC+CP+q5pV18iWbj984zh
         acgfLNm5fh1BFvnfaw5+VJHTdsplTtxo151kT0qzio8XdG9Dth2m+wJiP3TaTfjHTBbP
         18lw==
X-Forwarded-Encrypted: i=1; AL+hErH9j/gfx6elefMgAbHxQwcozICsikMWG1PvdIc8P6j1gcABixtNt1KlkFt4m6EMJjgpfaouRirQUw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/z+5b61l6SzfftubCPi+1mY5nf//ZACxNVGlgFy17vtPfypNn2
	OWn5qJhGn+ri0kp9RZ5Ehaa9AMUuO+ikJ4DASUOsR3tg3gQ2czXG0xXM
X-Gm-Gg: AZFdTZdoXdFi2esavXlBK/P3g4+smvWCjpa9EYtOrwp1f95qqLNBn4/9jyiMEMyp7GO
	mNgqy3fHk/WLGnhlBT52Wk3Ft2XbUTsWudljbI3I04WSQLDm8ArQ4r8fshS0TjLBAfGpAn4R6dJ
	fG0H/jIbKbzE0V94b2yt1uENik1jK8HicRK6d62GhZQOtFOss/t+eR+Rr8WimacGmjW9Q1YOnSA
	eaHM1iUIaEfa78IyUcjwDAku3Uheef+uP6safqlIfM2pO84Bmohl3k05jqVx/a5esPI9nkNmvFs
	9kB4OTM3Y3sDP+d4PpkScTnnmoFU5NMM4K20H+DG/QLZuezwT5PPrOywwe4YSxQSR4Ohl9DRpFC
	p33qn43ZoTjuWfHi4dCBVZhR1WXj3an9SMLLR1unJfEtwy5KikYdPFatw45PjsEjtjXrpPihXS4
	6K4yzRp/xeKXsWs5mF/Uy9u+ZgEqz2Nf9qFuBXmwnnGciBz76kmr/S3EYmMNHnsfy0mKvYSfIC6
	GkAmj+p8tztY1rG6kVaG6Y2jVRuRzPqsSsLcwhKWrxVyayMWsxRcMAfz9PhrqzbcFUHXF6FHcia
	jUlW5Ze96yVtt5MFiKeBk06OAYoLFxLSVscPqulgMHDLgdRrlAnwWbwcneolwfI8ww==
X-Received: by 2002:a17:90b:2e4b:b0:3b3:886d:621 with SMTP id 98e67ed59e1d1-3b41c9e52bamr42719190a91.34.1796269016536;
        Wed, 02 Dec 2026 19:36:56 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:36:56 -0800 (PST)
From: Zixian Zeng <sycamoremoon376@gmail.com>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Vivian Wang <wangruikang@iscas.ac.cn>,
	Michael Opdenacker <michael.opdenacker@rootcommit.com>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Chukun Pan <amadeus@jmu.edu.cn>,
	Anand Moon <linux.amoon@gmail.com>,
	Andre Heider <a.heider@gmail.com>,
	Rob Herring <robh@kernel.org>
Cc: Zixian Zeng <sycamoremoon376@gmail.com>,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: [PATCH v2 1/4] riscv: dts: spacemit: k1-bananapi-f3: fix EEPROM page size
Date: Thu,  3 Dec 2026 11:36:19 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-1-4e62be7bf32a@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
References: <20261203-fix-bpf3-eeprom-v2-0-4e62be7bf32a@gmail.com>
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
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=954; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=G3jnu1kKbMX7PWZfKZrKHcVA2ktYce9jjEmqxKm/8X8=; b=64hd7sH+P+g4FKcaV81HRCwAy6q5bJEP6q/LEO5YlPBTrII5T58QpYAU5ihYvUK+9LzM+m4V1 mY85vIZRtajC/aLwGUI9RP2F83qkogRcia2pMkoX0X3qKOG7S4gECP6
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit

The Banana Pi BPI-F3 carries a Giantec GT24C02B EEPROM: 256 bytes
with an 8-byte write page. The device tree declares pagesize = <16>,
which does not match the datasheet.

Fixes: bfce75e2345f ("riscv: dts: spacemit: add 24c02 eeprom on BPI-F3")
Tested-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
index 58035d886bf6..1db896536256 100644
--- a/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
+++ b/arch/riscv/boot/dts/spacemit/k1-bananapi-f3.dts
@@ -195,7 +195,7 @@ eeprom@50 {
 		compatible = "atmel,24c02";
 		reg = <0x50>;
 		vcc-supply = <&buck3_1v8>; /* EEPROM_VCC1V8 */
-		pagesize = <16>;
+		pagesize = <8>;
 		read-only;
 		size = <256>;
 

-- 
2.56.0

