Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674287;
	b=qoyaKVv7NKTqpp1AL/asVcfEc6g2o3eaT8Cb5DSPkLzF+KXSzpYe6qVWpavTk1yl8Naq
	 d303RUykF8n3BGRCqzSjYokZmuDtUqQVeILjY2WazNSkRI1XVDrqEbcBR9FoiLnFf2jqj
	 Sn+1EpzzwT2CA+/ST5R/5zpdCLh9OfIu/gkdx8/MiMNumw6m726H/BEL77zcZEL72W5qD
	 Io9EXwrumrb5auICkh4Jb0nzvS3uyXk+034rZTJvs0eNq+Ky+sukIe9erEHZb1/lVZ6pp
	 y7tE2EoaNfgCiNDzEQUZvJVM9JK2IQyyDIHTMgoYnLc3b32sjnOvwNQSIeTYp9avfIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
	b=eWZfazn/owXvZnGfO7LyBc5QXf1NH5fg3fy5KVAAS1Qw0G1if/BMdmpGQk2Si2rSAawn
	 BI9KKUmOD1LkMKpxB7cl2k33+bekkGmXwYINqs8l5jMqH9uHQ2uglXTvV5UoVsdBjnZBW
	 7u69lWMOCBrFwxzqMMLPQJz7ZgXgtMN2dmdE8G6nZoyaB0cDRXZde90FEwYQFVhgwqthd
	 VbVFH7Z2PBACsT5YJDsVRsxdKLDMwt6nuBQ9SrxC5WiafNHDjyVHcLj2XNH/gP/9xdXtX
	 zmC0UVqR2/7sPHocD/p0wwyHipN62stuan3ql4/p9ZjifrKUir2RHN4Af4YQbAtNnSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U668sLcK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79483606A68B
	for <spacemit@lists.linux.dev>; Mon,  7 Dec 2026 20:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79483606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U668sLcK
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f066274caeso21446255ad.2
        for <spacemit@lists.linux.dev>; Mon, 07 Dec 2026 12:11:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674287; cv=none;
        d=google.com; s=arc-20260327;
        b=Bh3CL+iFNU0SijJ/TD2NQD7kKJXSRICng20YYc6UPVaOl7+kL9QOxGmC/0BXbc8XRo
         LlHFCyammyiVn2iFdT5r7u8ETUQ9n/edkVzNVj58uwUW6kvDCv1mjbc/10lxM8GYQeJm
         ZXyApxt+248IFYbT/aiI+I1KD7UWyOgan5UKt9UbhksfIBwyXanCep9ScETfpZWI39Cu
         +993foMHujvz35ApHU+zO5DZMjwdDtpj2AZhx1IVO7qdDl4YGNhJP0+8ahHfUhAN+KGN
         GrUlpuZ9EIRMIp+hiZhtL0GjIri1qRWoSCslotbr4jUo5n69ULsMKb2nseOLf6VzAhaa
         UiWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
        fh=k1VjqOFtFFmhJb8yhx//Gqi/cb9SHnQJRBkXfTIORkE=;
        b=kcka78k7Tfs8Qaj7z+UZ+zyvpW7KvglhRlgBhcYL5nA9mIlbbzP6OMiYUFztQe8wm0
         5ir8Gb+o8NrEGHUCTZ9AiGFvQqqmNaQXcKOKpoTWhRT2I8979ob4/FaLN+928uRLlk1B
         byz/Je5jhBaFezzF0n0cPeDJ1i9ysAV8A8WmKkEo79VFYAB98X3bO8KixvyQHON4lxdI
         p3cWEcqqM3I1T1zgb58aMeAgEX1dwf/zWPRQI5p4pvZA7Y0ke4ZSO0PHLPKktp4S25sf
         U0ZfIfgpvgkBEPNXHUmNMxOIul6zqdlQTqIEP7GwDtelHwDwU4DXnXFMvyCt69xZElJI
         0ycg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796674287; x=1797279087; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
        b=U668sLcK+aDw7FO3Rp47V6AmC/d9GuozBm8bCBMlijr97gyTqVMirl18L9a9NNxpZv
         7EROGqK/rr9nHEl5t90vc8zOPcladDVtPQWAvUlTdR2rz7qJcVa7Kr0kaYDCLVUv69B1
         Qnmb6XqYZMsnlSxvfjZ/VUJgIAi8Og1TR+ApOeFW7Rl/vAm9GIPrAE7Fp4gbicXeicDe
         R95Q88mV1D+dWHOusSydLOPLWPqqAX8ddPZ7kGg4Y6TNzjHAvOhqTKUew8u6NmqdYbxK
         eUNRx/Bc2L+JgVkPEaWfvOJZFCy85l3Uc+vV/aMoPMCv3kKs1kQIWJOA6C7ISRis3fEA
         lzJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674287; x=1797279087;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
        b=GW4fxULR2b8ohLB9E7XAokmyjWIlP45fMs0iW9jLOMNTe9K4Z8T00kHSwMUXunW/p+
         cBLLwIgKdHzLvUUDcKQU4CkupHMbU+N2xvygJYRjaKKX70TF4PfxHa7A+0bs5zCgBxny
         HblU8bf4f8ffSkzHLL2yNV8kT2vQzKRTTYOU0uvQO4KTLPdZyjrcLLNGoqiH+yH0qWvM
         v9kizydy+OfrPh9sIzZMyzlIyeMWTMJugj5Gwq/h3MzCnKxqin/Rd+z+OB540LIYT6Pd
         TGPGunydwwzjnRjJ9NC27zzQykBFma36Hz1GNEpqdsFDAQ/XaVQsBKREyngbm1QJImc7
         nx3g==
X-Forwarded-Encrypted: i=1; AL+hErES769+1I8CHZ88HBDrypzQy931SBbj0GsQe0LMZcokgBxSao10iTaUzK4u9RBe01p+LfS/a6tOMQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEI24CXCe+t5W2wRDMsXgBgs8q8QbhvmENHCWzz8bC2/1DCcjB0
	Y9QcyfgCYaTCZuXL3aJTQcs0SP92czCzPO19Sp15gyU0yX4ZuxL60WFNxh0N2kU/hyQHdi8EFBY
	ZdUOo1rSmhhgZQP9/LZ2SXinLxZxt54U=
X-Gm-Gg: AZFdTZfALSItQhjgcybK1j6amValPngwxN8mCgSDuuq/8aGu6YP6KDPcT7rrTYixGxJ
	2p9L15qjKxhtd6EFUfFvVTDCNwVzYmlxOtlr80Kx4SvyBvXHiGJlcFsCKDlAGr10dYPVDxzb9Aw
	CSl4bb+6ki8awpbkYsWcp6HbiCKjQmknBc+MpO9abGNudTH/6kKV5dspbLyiqVRf+rwT4g6/emo
	PfsdZwTdlwilWVE+M/fP3WMaZkcoDvJ3Za7xv50DpWhXve5asfVjDlbsX/qDqJJyiagDOIrM7PX
	BTQMhnGbzT9x+nj8yliqiT6G9/BEAvqv/QrJgsmgbWh5x1VC+cLVWRALzVEOrPr6EAeozxnyoug
	939RMKczlf1vWjs0kEeKAL4Sgx98ACx3U5F/ylA==
X-Received: by 2002:a17:903:2391:b0:2e6:1828:59fa with SMTP id
 d9443c01a7336-2f1ba13d27emr119371315ad.18.1796674286806; Mon, 07 Dec 2026
 12:11:26 -0800 (PST)
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261118-orangepi-gpu-v2-1-f68676f844eb@gmail.com> <d148927af0eecb9cbe564f53fbccfd9b0980daea.camel@imgtec.com>
In-Reply-To: <d148927af0eecb9cbe564f53fbccfd9b0980daea.camel@imgtec.com>
From: Iker Pedrosa <ikerpedrosam@gmail.com>
Date: Mon, 7 Dec 2026 21:10:00 +0100
X-Gm-Features: Aa3M54pHgiTKtxZ0j9TSYYUetKOSFmSCrDK3KWZGz_lnsHiaUR_Y9RvVBnQNllA
Message-ID: <CABdCQ=Mr+omm9wbGOAibk-U3Ceo=cjzn=dm-H09bMjCo0Rot2Q@mail.gmail.com>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k1: add PowerVR GPU device node
To: Alessio Belle <Alessio.Belle@imgtec.com>
Cc: "alex@ghiti.fr" <alex@ghiti.fr>, Luigi Santivetti <Luigi.Santivetti@imgtec.com>, 
	"robh@kernel.org" <robh@kernel.org>, "tzimmermann@suse.de" <tzimmermann@suse.de>, 
	"simona@ffwll.ch" <simona@ffwll.ch>, 
	"imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>, 
	"mripard@kernel.org" <mripard@kernel.org>, "pjw@kernel.org" <pjw@kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
	"maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>, 
	"troy.mitchell@linux.spacemit.com" <troy.mitchell@linux.spacemit.com>, 
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, "palmer@dabbelt.com" <palmer@dabbelt.com>, 
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "spacemit@lists.linux.dev" <spacemit@lists.linux.dev>, 
	"dlan@kernel.org" <dlan@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>, 
	"airlied@gmail.com" <airlied@gmail.com>, 
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>, 
	"aou@eecs.berkeley.edu" <aou@eecs.berkeley.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

El jue, 3 dic 2026 a las 18:15, Alessio Belle
(<Alessio.Belle@imgtec.com>) escribi=C3=B3:
> Is this Mesa version < 25.3.0 and if so, any particular reason for using =
that
> version (one that still has the -experimental tag)?

Honestly, I don't recall the exact Mesa version I had on my initial test
setup and I have since reinstalled the system, so I can't check it anymore.
I likely just wrote `imagination-experimental` out of habit. However, your
email got me looking into this and I ended up enabling the `imagination`
driver on Mesa 26.2.8 (most likely it wasn't enabled in my previous setup
either).

> Did you only do lower level testing like above, or also tried running com=
plex
> applications and possibly Vulkan CTS?
> Do you have a vulkaninfo --summary to share?

Initially I had only tested the low-level kernel bring-up path. After
enabling `-Dvulkan-drivers=3Dimagination` on Mesa 26.2.8 for riscv64, I ran
userspace tests on the board (with `powervr.exp_hw_support=3D1` on the kern=
el
side and `PVR_I_WANT_A_BROKEN_VULKAN_DRIVER=3D1` in userspace).

I haven't run Vulkan CTS and Wayland WSI swapchain creation currently hits
a null-pointer dereference in Mesa, so I tested rendering using the
headless surface
extension. All benchmark scenes (vertex, texture, shading, effect2d,
desktop, cube,
clear) completed cleanly without GPU hangs:

`vulkaninfo --summary` device output:

  Devices:
  =3D=3D=3D=3D=3D=3D=3D=3D
  GPU0:
  apiVersion         =3D 1.2.354
  driverVersion      =3D 26.2.8
  vendorID           =3D 0x1010
  deviceID           =3D 0x36052182
  deviceType         =3D PHYSICAL_DEVICE_TYPE_INTEGRATED_GPU
  deviceName         =3D PowerVR B-Series BXE-2-32 MC1
  driverID           =3D DRIVER_ID_IMAGINATION_OPEN_SOURCE_MESA
  driverName         =3D Imagination open-source Mesa driver
  driverInfo         =3D Mesa 26.2.8
  conformanceVersion =3D 1.4.3.3

`vkmark --winsys headless --present-mode fifo` results:

  [vertex] device-local=3Dtrue: FPS: 162 FrameTime: 6.173 ms
  [vertex] device-local=3Dfalse: FPS: 163 FrameTime: 6.135 ms
  [texture] anisotropy=3D0: FPS: 164 FrameTime: 6.098 ms
  [texture] anisotropy=3D16: FPS: 163 FrameTime: 6.135 ms
  [shading] shading=3Dgouraud: FPS: 103 FrameTime: 9.709 ms
  [shading] shading=3Dblinn-phong-inf: FPS: 77 FrameTime: 12.987 ms
  [shading] shading=3Dphong: FPS: 55 FrameTime: 18.182 ms
  [shading] shading=3Dcel: FPS: 55 FrameTime: 18.182 ms
  [effect2d] kernel=3Dedge: FPS: 55 FrameTime: 18.182 ms
  [effect2d] kernel=3Dblur: FPS: 29 FrameTime: 34.483 ms
  [desktop] <default>: FPS: 56 FrameTime: 17.857 ms
  [cube] <default>: FPS: 344 FrameTime: 2.907 ms
  [clear] <default>: FPS: 848 FrameTime: 1.179 ms
  vkmark Score: 174

On a related note: would you be open to a kernel patch adding the
SpacemiT K1 GPU (BVNC 36.29.52.182) to `PVR_GPU_EXPERIMENTAL` in the
PowerVR DRM driver?
