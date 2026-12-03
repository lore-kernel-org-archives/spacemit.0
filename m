Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269028;
	b=NDNmLzmkmTe8Sl1MUdnmMHVRJbfFwSQP5EcEnGc+6oGss3TYcuDJ/f2UWmLP8KBGYHKk
	 tX9VtB+jeBwXCGSfypI0tnk7SCg8fN60JihU/PMQPKPTC9pep3rj9U+Q0EBG5tLtB1eVY
	 96lHrFpA710cidlsGgC+RGTqoR5+UIB12FgywVb3eOcdH2l6/HySemDSZLgUhWPDPDUqR
	 OvRZY19WBfCP+qXX2EirIDnAYfe4/4q4QgHK7Tppw0oTJv1lpMh1mAtWHg9xmAPXsnK88
	 voVeiSROaceBY9nuzKStM3cVSR1ZS8DmJDuja4VTyrXOIZR5KCP6Zzu/fCxHQfiI9Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=NIQjGhK4k+ec0Rl/4hhZ5d/7BThNbGJp3EZiKEiF4sM=;
	b=SNRZo8T4AcnmEECA7eVhDwbXAJyvsWzSPB5WOpMq7RyL7gA1key5Wv5uFqfqmHdTJOZ4
	 uUJ3j3zr7gmBXoShvXc6L9/+AbS+hkwCurvXqEuZJpNl3TqTRdJ8jJuYddpIHQWgFnaaV
	 nphhADA1oRLbfhCWmpetmKrSVnn41Z7ahBEQrKD0W39duRM1PZEsPFau2NPpeJ/9/aNHi
	 rK4zSj0nY77bJFjhAMIXt2yZiiUQthxv4/AvBO36tkTzgIC9d9qSUuTh1nQk1fOhVc0gC
	 4qApCMuGAaM9GmiESzuAYHmqCeM3n23Z6dj1AbQEyDRVkzIfMh4wDsLBG2ep3ogHvVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nv8bdPaS;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F5A606A322
	for <spacemit@lists.linux.dev>; Thu,  3 Dec 2026 03:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F5A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nv8bdPaS
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b904d10882so5778168b3a.0
        for <spacemit@lists.linux.dev>; Wed, 02 Dec 2026 19:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269027; x=1796873827; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NIQjGhK4k+ec0Rl/4hhZ5d/7BThNbGJp3EZiKEiF4sM=;
        b=nv8bdPaS13rDIruxc88JPxmAi4OarFIHj4uCucSGwHD3i/LGhDVB/nxvgLx4ZKU3vL
         F+gFiUuIObqiZioGvtsQ3APta6tglibSiEfJAiCuqsO6qiAvaKZLRyRryyhAB4RdTodg
         roKvG+6lv5a6f59jdy3fR3Dc/1qRDv27zxjc5bydqrVjD5ZRIVouoiFEWn3JnFYCSXS7
         zvieEg3k0gxkR/aRagcrm3QHm6/9SEoN/biOfRD5nzKTRbt8AcjGnWbnWQJtQuLb6Qvx
         Wt5S0tcwYdpQ59Lsx4czAjwJcuxzK+AWuUdxKA4m9K94RrIT1mAig9FlVs7wgq9zurpS
         g+5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269027; x=1796873827;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NIQjGhK4k+ec0Rl/4hhZ5d/7BThNbGJp3EZiKEiF4sM=;
        b=XuZXFb5Tl7d8tf3V1OT4RxDQ9fxsNmHhs30e+aFhUMCKD9n86k+cA/5ev2115zrxQh
         frqLlWc3PExv+99dDM9GuCvbMl6MwSpTYb7K/J6HfjzhEc6IZcpCS3JXCxZ5zX5P+1YI
         +6DOUR2MS2AIqENzrkUAla/1wzKFvDsmalf0k0bXou0cwTvo3mQt/B+KgDZCTBZ54ICw
         j3aeq7HoayQBrrh+vxAbS1kNavNBrNEmNEjzjAqJJ7xcl2nPbGtr4UlPY0gY2nBhJVpp
         +1+oQ0ZbvHFZbwgW68ZRd5nAlLoi+gLoq1vMvgsET1M+CHvZW/ZgjHiqfv+BMSEAOCwB
         RtSg==
X-Forwarded-Encrypted: i=1; AL+hErHvK8OTSC4u/7JufnFiG/6hcTT+Eu/z+9i+idFP3JV0zHR93iwvM7DHix1TccdD0vfaGdJ1SS6yKA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9dgJHqWlzVNRPbQNDiBeJi6+qptMVNZL89S/8i+9OLL/C61iqw
	9mJl7v07XzfOnm7lAmSdmD4TGAgiTRqIyUnz1iHC642ajzafcCKy8kDG
X-Gm-Gg: AZFdTZcz2dc0Q8BRUw1Z56eZP+KaAQPkm1nsTLXn8VezI9j1BB182JjJGX1/j2dQKgu
	i7w/LkdzCU8FsS4VpMDq+/XFuGPJ2UcUDmy9rPz2LciB46J+Mkymelwr++zDVnnY4tLg41dCbk6
	MxgJElg24Mb71zlcbCSDPVP/ff709dlXsUrEyWq4mf2ZU5mAFagilfbU8KvLZp6Yp1hfnvuLMJp
	R6rJE34TdmidjxGHjLsf4QmoBF9ChG8d3R0ZCbi20BkxZJ+0vAOD9Hy0vu6xXD70YPrpGlemZAS
	t5EpmhhHNlZOPj8JLPpnF/YtVhrugWcejS3rtGOyRVPcN5LeDSdUYtFQv3u+CUwKGautNcb1a3p
	bSS6pICF+uwsUmORX0CuNhFhJXlg8EL6rD4pU93YTk5zjm3+DfE/vZnk31eMnz6CrlHpyskCrK6
	zkPePWCjBIx3KWwb8lO8zonNmSrIPlsNsJlKHVCbCPCTFsjH9ZVMNB4noFGaekSaOggfeLe7RoP
	XUIfRSez2wfGCc8ZVMU93sTwIH3t/QyvPxwQwDg0wbVst+Nz4CYYeHEEATjXJ3Zubx/MLTyRU/u
	Ker5Xqba7IoK/oa4pay2UrmNFZViaOuUz+FB9GrCpouv
X-Received: by 2002:a05:6a21:8197:b0:402:9f7a:141 with SMTP id adf61e73a8af0-4029f7a01cfmr32546816637.11.1796269027068;
        Wed, 02 Dec 2026 19:37:07 -0800 (PST)
Received: from morise.tail.syca.top ([20.89.104.82])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc8829sm23229832a12.8.2026.12.02.19.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:37:06 -0800 (PST)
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
Subject: [PATCH v2 3/4] riscv: dts: spacemit: k1-orangepi-r2s: fix EEPROM page size
Date: Thu,  3 Dec 2026 11:36:21 +0800
Message-ID: <20261203-fix-bpf3-eeprom-v2-3-4e62be7bf32a@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268889; l=893; i=sycamoremoon376@gmail.com; s=20260926; h=from:subject:message-id; bh=rqIFrMNf363DAZF2Ki1ZrUw5spZPnoUzD4XafrsjTfc=; b=ywaR5V2qykd6vozPz4CPo8pnapcQapou3zpt430pn+19CSNBamfIYojRUzEqp7pSblBjEcPr5 lMTShO0VGM/Dyy4Bpmvaisih+TAnl487JEVHze8qlegXmd9suU5TEri
X-Developer-Key: i=sycamoremoon376@gmail.com; a=ed25519; pk=xO+BwE3DuX3uCUVEo06fonjJtjMp0vUdCPuPP450qO4=
Content-Transfer-Encoding: 8bit

The OrangePi R2S carries a Giantec GT24C02B EEPROM with an 8-byte
write page. The device tree declares pagesize = <16>, which does not
match the datasheet.

Fixes: ac436e6879f5 ("riscv: dts: spacemit: enable onboard eeprom for OrangePi")
Signed-off-by: Zixian Zeng <sycamoremoon376@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts b/arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts
index eb77aae9d600..a89970b363ce 100644
--- a/arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts
+++ b/arch/riscv/boot/dts/spacemit/k1-orangepi-r2s.dts
@@ -158,7 +158,7 @@ &i2c2 {
 	eeprom@50 {
 		compatible = "atmel,24c02";
 		reg = <0x50>;
-		pagesize = <16>;
+		pagesize = <8>;
 		size = <256>;
 		read-only;
 		vcc-supply = <&buck3_1v8>;

-- 
2.56.0

