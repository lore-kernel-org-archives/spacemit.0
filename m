Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183886;
	b=fKPQAY8BVQia2c8VmQKF9rzFJbe0TXRjnqdHphsw3mNaSXLS3Lwa9CYsCnwZ9YqD4Npu
	 FIOvvh3R5FxEf37l9ytdD1X94xqUmHpx/rB4ZbQyBnoMeV8EB0JyXz/8MhzE2dFywyYPM
	 BW77ENFbNezvrkVDtvAV14KIed8oy4XuQSFalotYUZQ5eeXFdfWELHyZE5eMPx2NVaabl
	 Dr1YWI1Tjwdd0f35rVjUINHF1ZeqAehhlFO7DeyWsQbe0fz5KUrm3NeHev33GPjn+6FTr
	 2Vy6MwUQD3Rfip7tFomRG70DXHUOiB+KeV0eLWptlZPe7yMwT87X75u80KxtniIXHGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183886;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=E+Zt9ns55KtDbJtGlMgg4qnGz9CkIRI6lbCn6Wlfbys=;
	b=ORl5HeHjZRGeCiVC3XNORRuPJGH3qJkKQ3mbXOYas3p8U3syfB5ppY3I+wL+5wogHrp0
	 A8SiZBFy3LmUhoCQ36Ts9/QxCe2jVtFQ5QJC2u+0M66htmpyN7tkHvoUOFI5IoEw2ovHv
	 VSE2lhLLxQTaAdkS7pzrsncZzIZiLc+N8XJYtd53RTfVbLOc7rjZcLIfLpyFPpFOR8WfO
	 Nq3NA9MxjPCC4udXIuCZjhJVwiL1WOmSeLd1y/2/Iz2CBe//IqkEIAJkV3hev/CKLewU3
	 c4w/xF0sdW5Ix3beZhUkbifqT4pfG/QeSd49rOYVeFZ3zIIraNsOFvyiqDGjfi5ni4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="SmASjER/";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25D8606A32E
	for <spacemit@lists.linux.dev>; Sun, 13 Dec 2026 17:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F25D8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SmASjER/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797183886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E+Zt9ns55KtDbJtGlMgg4qnGz9CkIRI6lbCn6Wlfbys=;
	b=SmASjER/QKicxSlvebKgZJCPPh0zrTvMJKVr5YsC86XBoWNe6eW3AeQi1RGfSVjVuhww1k
	Fcmr/1kxetPwTzWveRl+F5K3lf5CYGeXszOK628vXawlAWMEumRTRXCiArcmivw1ow9d8l
	IOq4f8e52B/UTIddhdvna5um05fkaTw=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-661-qrqEC8GMNTeaip07OyoSfQ-1; Sun, 13 Dec 2026 17:44:43 +0000
X-MC-Unique: qrqEC8GMNTeaip07OyoSfQ-1
X-Mimecast-MFC-AGG-ID: qrqEC8GMNTeaip07OyoSfQ_1797183882
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-49953abe51fso26288855e9.1
        for <spacemit@lists.linux.dev>; Sun, 13 Dec 2026 09:44:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797183882; x=1797788682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+Zt9ns55KtDbJtGlMgg4qnGz9CkIRI6lbCn6Wlfbys=;
        b=2LdN94MFj4HAX0ybZ84ywNGW5rZgUVZMcTP56V8C36DFJIWmTxGffXL4sy31cZ6xv3
         KLwMwD7Z3zNfRAy/5ziV/PK7zUawRQGQWeGNe+6ZzPWzZT/PVn4kkS6pqcDuGbcH5aEU
         4jWbbzvS5t0/VFhwSuzDUXqBzDy63sGbqwwGsMViJAnj8pkGWu+7dVwxaua6xaHNHShj
         /FQ6tbWLCU2/mxWA4pWsy6UoDTfQFvmZeXRZ+6I9+aAx8ecHDTuv98Mh4WtYDv2RRko8
         1faprlr6yDOL3HlA2TULUomnTXDvbeONqFG2X7F09kSySi41FOlxJDagOHavEqs9omeU
         mmmw==
X-Forwarded-Encrypted: i=1; AL+hErEpDSkATtLTodP3JsHbTh9/w9Cwy/avtJkaCYBHmEI7/AF4+J726BEA/X7HL76Oa+sfuDLJ1MEzXQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+IrIErCBWib/kzDSzJyosL7a7dDWtCEkXa7cVUidz80jrATeti
	IcydI+6HEegBH6dF0lF04IWmQZ/IZhUVgvw/jSeS26/cwMQhul2yhkoaxYubyNX8eoqvxqDAss3
	vJIZbDd2kUjlPiaSGiy0/kIE9VjHyJRovVq+WvnRzKaOcSgluqAP8oRihdopG
X-Gm-Gg: AZFdTZfoRk2tT9YVqs4vrk4l6eYyflMY87VMbaVac73PIEVmnrZBRpYKvUHiPBR7IOy
	Dw4mirxm8lh3iN1TS9apBnB8ydbnhpECDeMiHXl99BLeG658ApkArL6UV+Oa6D/MldaTWKNN8IP
	48g4nF0Bxz51FspjMKDxTLviObI+chOae9DGdm+hQd18wyO4213BH0YgyXt7Dm3F2ocln2NRb50
	//2aE02xWapqTs0DOwbGocpVfhp7PlAEFseDkc1jgX2UA8jaTyeeacRQA5PQIM/u8qm9hTiWYcr
	qWbo0bA2gM7c1JEa5Rzt1OyEVs9hFVudBsAQWvG2gVILnBLZ6ykogW/tazybQe+2AdH3aUUgJaD
	eVG/eQgb3TZaAjkQkpvZ5GA0Nsh71DQXzNNTmwLP5T2Y7/uzJ/kzyzwaD3QAbEo1AjTTOtUGxeY
	y/MV6tU9h8Lw+E/Qsi752LNd5QiJWdgNGLvX0RVui3NxfuxvMctruMRDm83JF4GhDv6ho+mDLRd
	LGuALPQa+CEzFeA7Vtz+0QJkrrinc5ZcMpKUJbIChHqthXpTV+9gEvd
X-Received: by 2002:a05:600c:548d:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc368c4184mr73794635e9.24.1797183882133;
        Sun, 13 Dec 2026 09:44:42 -0800 (PST)
X-Received: by 2002:a05:600c:548d:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bc368c4184mr73794435e9.24.1797183881746;
        Sun, 13 Dec 2026 09:44:41 -0800 (PST)
Received: from [192.168.1.99] ([67.218.232.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a3f92aasm206700215e9.2.2026.12.13.09.44.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:44:41 -0800 (PST)
Message-ID: <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
Date: Sun, 13 Dec 2026 18:44:38 +0100
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, me@ziyao.cc,
 linux.amoon@gmail.com, shuwei.wu@mailbox.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org,
 aurelien@aurel32.net, srini@kernel.org
References: <20261204142313.137015-1-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: k1Pd0xxOxMC4Mcx0ubDwRSci8Dloakdd6oIis5aH11M_1797183882
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 4/12/26 15:23, Jiayu Du wrote:
> This series adds polling temperature monitoring for the SpacemiT K3 SoC.
> It exposes seven on-die sensors for the SoC, VPU, GPU and four CPU
> clusters through the thermal and hwmon interfaces. It does not add
> thermal trips, cooling maps or interrupt-driven updates.
> 
> This series depends on the K3 eFuse v4 series [1], which provides the
> NVMEM driver and the primary and backup voltage reference calibration
> cells.
> 
> Tested on a SpacemiT K3 COM260 Kit after a cold boot. All seven channels
> reported temperatures through both the thermal and hwmon interfaces.
> The test kernel also included the separate SoC information patches,
> which are not required by this series.
> 
> TSEN CFG bits 25/26 still need clarification. After enabling the sensors,
> the downstream driver [2] sets both bits, reads back CFG, clears both
> bits and reads it back again. This RFC leaves those bits unchanged.
> I have asked SpacemiT what these bits control, whether this sequence is
> required, and whether there are any timing or readback requirements.
> I am waiting for their reply.

Hi Jiayu,

I have tested this series on a SpacemiT K3 Pico-ITX board with the eFuse
v4 series applied and can share the following observations:

- Both drivers probe cleanly. The eFuse banks holding the trim cells
read back all-zero on this unit (which I have confirmed to be unfused),
so the driver takes the default-calibration path and logs "Using default
temperature calibration" as expected.
- All seven zones appear through both the thermal and hwmon interfaces.
- Idle temperatures sit at 34–38 °C across the seven channels. Under an
8-CPU stress load, all zones climb to 41–48 °C and decay back to
baseline once the load stops. Repeated reads show no drift between channels.
- Regarding the initialisation sequence: with CFG bits 25/26 left at
their reset defaults, the sensors sample and track load properly on this
board. That is one data point suggesting the downstream sequence is not
strictly required for basic polling, though it says nothing about sensor
accuracy on fused production units. I am also curious to hear what
SpacemiT say about those bits, as understanding their purpose would help
settle whether the sequence is needed.

Tested-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
