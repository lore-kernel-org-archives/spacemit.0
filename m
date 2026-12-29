Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536520;
	b=QM6LPas8jX02hvTX4gCku7xyuBxdDh1KFqRX+zcym2+lJ8fTIYWgR9qXvQyUkaMMxUgB
	 KNF7+7sKGNm5l+uy3ZbmbkFcQWxCxwRzOTnHSwEXSGa3ZTuxOBDrOXUqOq6Gi1cZ59NW7
	 hy6wwSkqFY5HDIUvtNq8YRQRaL26WMr0GDbKn8zHChQzU4sVnuFlptdVf6NuwOv0IUMV1
	 9BGnd9WyDLoouixlz08gCoWXhSi6NE86e4Hxrwws5gqfSBMHzwztGTNB9u43kqbBxE7Xq
	 I8kGq98wYMff+qkbr04jczcHe/lCopo53/vt0+3ReRazcNIlwUu25lPmEGiDb5Kd0cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536520;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:From:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding;
	bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
	b=MfmzJEFBH4FMz9UCVxBho6zh41LvynmlwrBQO38D1ZMa3iJUw2fPMiSbKVSw2/f3cnpI
	 244iuFZ/KhoTcpU66BtC/QQWG2jC9i5aiFrc62oaBFKMUSQx9j4TGXoDzOnyhGybv9i9M
	 ZA8fj9ih13dapMSchN+L6ii4YEyhXErmFAZpzF1ccEAgfgXdRy14UM1yc+wKAY+hFCP8h
	 Kv9N8+Zd5S0++I3DrmJ34ErXm7TOIjDtKRiKbOkAifgTCNh1Dl6QEx5zGolBciZ1JCmkk
	 kioccplu6IJhy38fGIi4r+FFidnX8CCpHvMq/hd31/Bmyh7sEo00hlESt5UzoP1AFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="FPnZ/GfP";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6D7606A683
	for <spacemit@lists.linux.dev>; Tue, 29 Dec 2026 09:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6D7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FPnZ/GfP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798536518;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
	b=FPnZ/GfPxhBef6SxhQShGJUSqg3I0KNmjihQvh4shKosaHAJMBwL5KoSInN/pz8CPBc21b
	+3C4a52bU98zi8YHr881i9C1haP6g9uP4WBqu2TFRlvjow4J3LKqpc31bBgI4FqX2UgczW
	w5T9K4wuIPghLLAx2wPtyl6FGXm9Rq8=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-475-VgPbb77dNISJFgqK8UDVTg-1; Tue, 29 Dec 2026 09:28:36 +0000
X-MC-Unique: VgPbb77dNISJFgqK8UDVTg-1
X-Mimecast-MFC-AGG-ID: VgPbb77dNISJFgqK8UDVTg_1798536515
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4f16d2572d7so723834f8f.0
        for <spacemit@lists.linux.dev>; Tue, 29 Dec 2026 01:28:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798536515; x=1799141315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u59OIhBeDepl1gRm31j3fAB/JULXd/4hkmWFheu0yHM=;
        b=ca315P7dsGJd69DcbePBYN87RTZYP01anuJ5tBJGwCqzhxvMvZOJkHRPbk9P+fq6Ns
         hib2OtPOYrETVLxvX6mQzo3zb1boVRdDbpWtU2oGSdFxkF58p2jlABiosSZIO2OPgD8J
         3TFzPzxmoTEMojBoQFD5MQwe58G7N+tT/ZFRSVG1NInyTJFQrN/wvG6oaOlYwZbhRn4d
         +auHOGoteXcAb4aVuaatkVtwlnX5+3XCh3W3hF8DGJifyVhMJ7Brega8fN3coqkAf1Xp
         7mLN3GFajonnDMyMY1872B1iHAk7qFx6dXh7BwKyjLGfZLqons74t0R/d+NCtDNXvQK2
         XbMw==
X-Forwarded-Encrypted: i=1; AL+hErEauGRI8z7+nfP5Dsjo04NxLqLcSad+1hYJVCba2IlHKRVAa/GKT+EbKgNVDjptR3cf9MKYcEFQZw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFIAiGbR0SThBhD8MtGEWFXMO9beHNvoekabqqTZqXjedRdiDZD
	ccRtoIOsy+cbYci5jjGM3DxOS6yw7flIPvi4LpkbDlYabRc/eqQFDwCIkS1OBr4FtdLuaQFmzPE
	vT7Iy1YXukHiH6cZ+rL4haPTyUtV9pRBNwYn/ARyA5ONQdDPsse51iJeElmrn
X-Gm-Gg: AZFdTZeHI9qJ1Mk4uG1tB1bMN3dkp5rpKNL9TUS/gbylItbrMx/WbNpntokU5MuvoVJ
	nT4+CUOlwpepCAkrXmmCt2Q8UJ/akUxugWjJVfJb6lTQJOGxe4YCS+MwNwMJS+OsXWATseiGnPv
	PGdCfyqmgZCIKv72Bi/UVmnZXo9+Dr7OV+cGc0ggswrtpsPpcInaJZ4/AF8pxZ9gxgqM94YX17G
	xtvEm+UeUZw2c/Ik996E0ZoUYdWDSTwKWrXXyJvkye0v02rHeK1Ooa5+Bz4Qq6xSUhFLNG1yMj3
	zecAE3MxiYRJu5MjmsvBPmFmusSOfmPuwKpvvaCFd5L2hEhMi+Eb2MeS5WFGrGSnYML/HKz/HJE
	IVHSFUGalKx9K71FGXleCpavz9FZJ5ilN3ibVsPWpJd0DAz76U5DBArSW84Qdck4DPSFpAOp0A2
	JqU6dPLxkBR1bFvuFFX/9Y+gId1fDJsWjuW186qCxEOVZ1sC6f2c89LHDFCEyNEp2IC6RlgnMn+
	rj3ZC62TxoZ1seZ95BLBFGoJbrfmY0K0D7LymYL5CixjJSksR/TmsRvWLERzTI7Dqk=
X-Received: by 2002:a05:6000:2409:b0:4f1:5f15:6fe5 with SMTP id ffacd0b85a97d-4f15f157272mr15690637f8f.54.1798536515358;
        Tue, 29 Dec 2026 01:28:35 -0800 (PST)
X-Received: by 2002:a05:6000:2409:b0:4f1:5f15:6fe5 with SMTP id ffacd0b85a97d-4f15f157272mr15690606f8f.54.1798536514997;
        Tue, 29 Dec 2026 01:28:34 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm47907612f8f.48.2026.12.29.01.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:28:34 -0800 (PST)
Message-ID: <410ba1c1-221b-4cf7-a6bf-b4878dc6b05e@redhat.com>
Date: Tue, 29 Dec 2026 10:28:32 +0100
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
Subject: Re: [PATCH 0/3] Add polling temperature monitoring for SpacemiT K3
To: Jiayu Du <duge1256@gmail.com>, daniel.lezcano@kernel.org,
 rafael@kernel.org
Cc: rui.zhang@intel.com, lukasz.luba@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, dlan@kernel.org,
 troy.mitchell@linux.spacemit.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, me@ziyao.cc,
 linux.amoon@gmail.com, shuwei.wu@mailbox.org, linux-pm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261228145434.47765-1-duge1256@gmail.com>
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: up8rVzBJEwHCKarb3zk6L1tC8Xw1V1BkHg4pASj1-oA_1798536515
X-Mimecast-Originator: redhat.com
Content-Language: en-GB
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jiayu,

On 28/12/26 15:54, Jiayu Du wrote:
> This series adds polling temperature monitoring for the SpacemiT K3 SoC.
> The thermal and hwmon interfaces report temperatures for the SoC, VPU,
> GPU and four CPU clusters.
> 
> The series depends on the K3 eFuse v4 series [1] for the primary and
> backup voltage reference calibration cells.
> 
> I tested this series on a K3 COM260 Kit with the SoC information
> patches applied. Both trim cells read as zero, so the driver used the
> default calibration. All seven channels reported temperatures through
> thermal and hwmon. Temperatures rose under CPU load and fell after
> the load stopped.


Re-ran the load test on the Pico-ITX with this version. All seven zones
work through thermal and hwmon, the first reads after boot are stable
(so 1 ms settle is enough), all zones climb steadily under 8-CPU stress
and decay afterwards, and no tsen interrupts appear in /proc/interrupts.
The unfused unit still falls back to the default calibration.

No new issues found. Feel free to add both tags to the whole series:

Reviewed-by: Iker Pedrosa <ipedrosa@redhat.com>
Tested-by: Iker Pedrosa <ipedrosa@redhat.com>

-- 
Best regards,
Iker Pedrosa
