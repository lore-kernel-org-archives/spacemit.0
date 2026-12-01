Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089633;
	b=Mvn6VCFewLizu9rzq/SREqCMtj2n3OXMMnRM38FSbnBuoxiaAfTKTHFXkpDB1Odg0xYx
	 EafFovqgSPCSzEdZkTt5KpaWVvF7e2Su7POvbZuojbXqyFpmwkm8OU4YmGUm/D8pA9kIH
	 L6if4xU+Ln2TdxLrfmmFoGV6iNv9U+rlyW/s0t5onvq4OPZG0HfJ3YgGvON7dTUdHclI1
	 GFouRAilTxIuytcxuCpzKT5IU0jpnkNPFgPmTTl4auamPR4j4m14ylAvHMtFXODhMkWO7
	 E1Ya8aIDrWqpXDWAhFblfmFAso1K4+J98ivSEYerz+JZ8CVnIKHa92pkq3W6qo4Pt2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089633;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=7dMHK2a/9Uax4+pXKqMT4y3DWlUvrQQ5EGLRJsH/l9w=;
	b=ZO9pK0tpqJ2/K1zc1Ih5eOaYhW9arRH/YEGJpO/thF90rnVqN9Ny2zFqOQRSjn5lrc+L
	 AZt14ryLdcTJs29elTNkls/3uSYeMbA2f7xO10TR/99+G6xirHAJ/7M32HrsBgMMi7d8s
	 EC0PGiW+vPnAd7JbcPa2/rbL42U7giy4PH/bzU6kwbvUWjWaTOEMqDL2IaaAKN4eQo1np
	 rO+wf4IjroRgvkXwUuZFiWZiNy4hSKrL9yL4TdQgnvaTkLn7r7qRHAOSeFHjt2QJrVaeU
	 uM/cnppBMiYdZMKcKi8dMcSfCK6a3Scj3bonDrkOfi662zmarEGGLyOjsxAszaTP5Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=wOuRXsAz;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D31F606A31A
	for <spacemit@lists.linux.dev>; Tue,  1 Dec 2026 01:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D31F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=wOuRXsAz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796089582;
	bh=7dMHK2a/9Uax4+pXKqMT4y3DWlUvrQQ5EGLRJsH/l9w=;
	h=Mime-Version:Date:Message-Id:Subject:From:To;
	b=wOuRXsAzfTBM7BF1Cq4gFk38ZmkJzBKZ0de/zHlxAPbCY8kfNZFBIcUI/ZgSjYF3V
	 LM3t7K2uPbzrRpdmdiwDgLIhjQMHRfVolJ3OFOVsq/4ctFO0FgQazplWp6/G6KPLEN
	 VTKGOgv+AGbirip7ZqhWsUm4Kw/JDQAEE/KAfSP0=
X-QQ-mid: zesmtpgz6t1796089575td4350060
X-QQ-Originating-IP: tcFItvUw2yUTVu+nT6VqpXG1cUcZj0l+1Ef7S14zIhs=
Received: from localhost ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 09:46:12 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9981684194162239085
EX-QQ-RecipientCnt: 19
X-Mailing-List: spacemit@lists.linux.dev
List-Id: <spacemit.lists.linux.dev>
List-Post: <mailto:spacemit@lists.linux.dev>
List-Help: <mailto:spacemit+help@lists.linux.dev>
List-Subscribe: <mailto:spacemit+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:spacemit+unsubscribe@lists.linux.dev>
List-Owner: <mailto:spacemit+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 09:46:12 +0800
Message-Id: <DN90M6YJMUWY.3K38LQ5LDBIPZ@linux.spacemit.com>
Cc: "alessio.belle" <alessio.belle@imgtec.com>, "luigi.santivetti"
 <luigi.santivetti@imgtec.com>, "maarten.lankhorst"
 <maarten.lankhorst@linux.intel.com>, "mripard" <mripard@kernel.org>,
 "tzimmermann" <tzimmermann@suse.de>, "airlied" <airlied@gmail.com>,
 "simona" <simona@ffwll.ch>, "dlan" <dlan@kernel.org>, "pjw"
 <pjw@kernel.org>, "palmer" <palmer@dabbelt.com>, "aou"
 <aou@eecs.berkeley.edu>, "alex" <alex@ghiti.fr>, "imagination"
 <imagination@lists.freedesktop.org>, "dri-devel"
 <dri-devel@lists.freedesktop.org>, "linux-kernel"
 <linux-kernel@vger.kernel.org>, "linux-riscv"
 <linux-riscv@lists.infradead.org>, "spacemit" <spacemit@lists.linux.dev>
Subject: Re: [PATCH v3] drm/imagination: re-check firmware idle state before
 runtime suspend
From: "Baihui Liang" <liangbaihui@linux.spacemit.com>
To: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>, "gye976"
 <gye976@gmail.com>
X-Mailer: aerc 0.17.0
References: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com> <CAKbEzntvh2jEzM01zta6G2jsZfqGn6ztjECb7ghe0-TPzyz6Fw@mail.gmail.com> <DN7QK1JOUKNZ.3CL5H25O5N27L@linux.spacemit.com>
In-Reply-To: <DN7QK1JOUKNZ.3CL5H25O5N27L@linux.spacemit.com>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NvH2zBBgt3uTbHQBI0ANtSRwupee/uwac/ksp539uVSQMlQx6pxLatKi
	tP0ViUvthglO2HXmyB2DG5CHoL9E2ysBfs3tGR7UceVtrzHYlGmEpq14Xk9HGa7andIijh2
	WwEXNh57I14JPTJtZTKHlnN14yh+nsEjFJaxqJURsEeAIz62IovLMEWFzAAtwiKomUUBcGH
	OhkxNhIKJZ/jVAy85lT1diwLWiDqfttMiFEavlOnICzX4XSe6y0Wo7xKb6dJm/SmIO3TfWO
	iVWeVNyBpYmDgMWMEOl1yIA8rn8czZ6deY7vAP92o8fggj74TISTDWtsvMfwXCrs1B+v/pP
	Cx/qJQYqQGnsL+62Ck0j8vnDUfQ5FdJI02oS8TRYpr+Z3mNyepmlH7uLKuSXDhL+7jD1wvB
	lhSGW9vxMynlHqf9Y2LCj8aP5j+xX8KiN2xDf+U7kiMnLZBzqApUBdqDYlMn6kDHNmJJL8Q
	vONr0VkI2HtA3JFQEgGyl3wvqLhN3FcmbKh8eRbQv3eJv2hked/wCaMeASncbpejXE6QVmO
	wfAhvssAkEVp1cqyV0ifmNXdMAAtsbk8BC/UwqYeoy7U11IeT6teOTKzXu4sYWic52GpxPf
	O6M9/pOwPyefLNSaZ4pCFXu/h6V3LMR+FvnmL6WvIVoasCCv4w86iNOWi1SVHu4/L+2qyNO
	SUjRRqF34yc7yK3wKCyE5USFbN0PGLjUT+C0zmEn6THqCEVTqCFssL2JxFl+xKzKv1eRg5P
	EFISCBL3NiYzXwMN8N7VbYOFkJDVNoyTdiBWH+kTskvkIRjNVzomOpsdrJ3mkneMRGneUVi
	4zW4GeRrqgdxY8a+5ko4559dFrQkSliMHBQ8+C5Nr0b2XmCQ8SGMvPs2c9IPTJktMtZ4e7O
	mVlAdhN7CB5ouiBouWyrvrX1XfI5JU74Zr4k7n+wmlrmX47Pyh5iQIqosDt74ceiBfr4RGz
	713ZcmwYaVbVV7BCDMj83PdZr2u+CPDmRKjnVqhbIboi1jkz7opT1vb4CoVld0URecWau8/
	E32khiYWbI8PCAlVSLsZv8uegisHVKLukzOZZbetauIPHTuRQprIti4rVLXYuPWNT2fW/mf
	SCrnoV3Gsqb
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

Hi Gyeyong and Troy,

On Sun Nov 29, 2026 at 9:40 PM CST, Troy Mitchell wrote:
> Hi Gyeyoung and Baihui,
>
> On Sun Nov 29, 2026 at 6:27 AM GMT, Gyeyoung Baek wrote:
> > Hi Baihui,
> >
> > On Fri, Nov 27, 2026 at 12:41 PM Baihui Liang
> > <liangbaihui@linux.spacemit.com> wrote:
> >>
> >> pvr_power_device_idle() rejects runtime suspend while the firmware
> >> hasn't reached ROGUE_FWIF_POW_IDLE. The PM core doesn't reschedule
> >> idle notification after rejection, so no further pm_runtime_put()
> >> arrives on an idle GPU and the device stays powered indefinitely.
> >>
> >> Move the idle check into pvr_power_device_suspend() and return -EBUSY
> >> after pm_runtime_mark_last_busy() so the PM core reschedules the
> >> autosuspend timer and retries until the firmware is idle.
> >>
> >> Factor the power-off sequence into a helper and call it from the
> >> removal path with runtime PM disabled, bypassing the idle check.
> >> Power off before destroying the job and free-list ID arrays, since
> >> the IRQ handler can still process firmware commands during shutdown
> >> and look up free-list IDs.
> >>
> >
> > This looks like the right fix to me. However, testing it on J722S
> > exposed a separate, pre-existing issue:
> > - The firmware doesn't seem to report ROGUE_FWIF_POW_IDLE after boot
> >   until it has processed a command.
> > - Without this patch the GPU just stays active after probe; with it,
> >   runtime suspend is retried indefinitely.
> >
> > I've sent a fix for that separately [1]. I think that one should be
> > applied before this patch. With both, it works fine on J722S.
>
> Thanks for testing on J722S. I don't think this patch depends on [1],
> though. The post-boot idle report is a separate, pre-existing issue.
> So I'd leave the order to the maintainers, and Baihui doesn't need
> to mention the dependency.

Agreed with Troy and thanks for testing on J722S and catching that
separate issue. I'll keep this patch standalone and leave the merge
order to the maintainers.

> >
> > Two minor things:
> > - The Fixes tag seems to be missing (as sashiko suggested)
>
> Agreed.
>
> > - The reproduction steps from v1 (repeated vulkaninfo on K3) are no
> >   longer in the commit message. It would be good to add them back, so
> >   it's clear when the issue occurs.
>
> Yes, below the --- line.
>
> With these addressed:
>
> Reviewed-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
>
> > [1] https://lore.kernel.org/dri-devel/20261129-pvr-fw-idle-after-boot-v=
1-1-f56572cc8f4c@gmail.com/

Thanks both for the testing and review!

I'll add the Fixes tag and put the K3 reproduction steps back below
the '---' line in v4.

Since the maintainer also requested some code changes on this patch,
I'll drop the Tested-by and Reviewed-by tags for v4 and CC you both
once it's ready.

Best regards,
Baihui
