Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8FA606A32D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 07:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EMj1pXLi;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WjaNP2uz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hJu88xrUO/GZc7hHgStImR59sAOIMt82ef6JpwYPUFU=; b=EMj1pXLiau0S+t
	cLy5UFPDKfVTUT7JCD5JIs8iBUc8As/IQjFxySK/lIgyZSZek93uswD1z5wi3cQ13+NaVDTZYezco
	ugZDSATz5yTzqqyBMtRcBzgjjB/7zdjp4GRjPuTTT2b8EwM7ivU5nqOSHUL2vKfgHCDWJaKHn8L+X
	NiAO4lvAhjpEcjgI/vwKWCljtaQ/P2v3uhNL/JVrnVVFAVaKb2KLjNYE+oyjDiAgWks9vPfXyKYkp
	qmPQDvf+VRTcYQ9QWvVEMbDMQagbkDhriIfnngYXh4FFg+ox9a0xi+SCXt7G8XB3WtXUpVywAR/hr
	mEEhpXQ2RF4DIsyfstkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapT8-00000008NmV-1qeL;
	Tue, 08 Dec 2026 07:18:34 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapT5-00000008NlV-1m1i
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 07:18:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796714311;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hJu88xrUO/GZc7hHgStImR59sAOIMt82ef6JpwYPUFU=;
	b=WjaNP2uzbbcnZJ7Gph808GcII3eVbXn9C8i2d3jI5fT5X6hBg2t3HeK6YJz2+HmbLIMhVO
	ogGlNMeIpALu8S+D6TzWMhPpA7t4C4zVMjmEBf946urlf2Kt5oHTvaGJe7zTV002ZieRyT
	ZxG/vKqEKwq3KkFIRrHo3EDmkmGxEmg=
X-MC-Rep: binary re single
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-453-Ob2uwMBbN1qOxfe3FOb4gw-1; Tue, 8 Dec 2026 07:18:27 +0000
X-MC-Unique: Ob2uwMBbN1qOxfe3FOb4gw-1
X-Mimecast-MFC-AGG-ID: Ob2uwMBbN1qOxfe3FOb4gw_1796714306
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8df43ca2a45so2989620b3a.1
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 23:18:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714306; x=1797319106;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJu88xrUO/GZc7hHgStImR59sAOIMt82ef6JpwYPUFU=;
        b=U9YYK9X+xfGRRUUj6Kyp5f66XJyKih1Kgg1Oz5jnXgk5aDS7UngirCtdOUpjTwHGXV
         3tc0I6lZOEdyLO6hi8fkp4IVFHm83P+Bhg5WDM0zeAe/ukossVBafDYXUhJQQw1SVLcX
         QlTNm96uQqzE9OD7Cb05fMduS++KLEJhjWf575VC3bgp2OqoxY+KgPFcOftOyNeGmkD3
         1w0yLElKXHfnaP4oLB+Xd89ek8Ylc6C3amnYyAm/DDh6FijmfEpuj8qkP5aCXD0GwSj9
         1un4RW58tY1/1ydoq7zoFDTgvwOBcduB0qs2lW4th3ZOoO66DXt5pzGos1+vbPC5eTRl
         rrPw==
X-Forwarded-Encrypted: i=1; AL+hErG+QEkqTtIm2nloEGXTU6a3GRDsOxRhDwOWH+d9CorplVeQgxZGGFZMLVUGDqKKFlzf02qsiA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/FE3Ezxr/TR4eTGnYLqr59SaInvswOIljDIMjRCImNoJiNxsoi
	XjJp9Ne6L61pWBa/hdM8unDh/6A7K714nlYKdN++Q3WTotIggMhtmvuT0HnKbfk5pvJwUFxdYtV
	IvJveD45nJWibm4Kruyb3So7aKHRiSsc0yzznOpOfSPnZFPdzKFmT5QEzVKIX/A==
X-Gm-Gg: AZFdTZcwa+TLfwNIVJ3m+410qlX1pnYeKn9S0l9b+RzYk137QbPq003XF3s45CeVxrE
	qJpVApOR41WZ+BNQLEDtqWicB0aXAD45TAozPdkWNQuc5kIoRyL7ZdaxiOtqaQ0Z9HiaHAL8OrL
	8By2YLX4CiQJ9i2Cf+wPaBIxaXrxGbEDoDBxTmq+2hwUuctRtPy816bq5wMhirxShSd3bohE+1a
	7WGMObZ7MiCoo6BGeX+z+Luf7hUUpr3p7m4ywTMdMaXAKuMCPHQbJyJuQky9DrrjRP2fFX9zV+p
	j73b5wO661DMxolk1u/GmVqYZwprQUgVNXSM39wx3eMOON0+L/UaYguWpbgC07YKWW5i1yaHMK1
	yquew6m14GpFuq9HDueBQhLf9QUSUJOFF3kOQn5D1Jj1QGQA/89O+l7OkyUg9MWAbum/9
X-Received: by 2002:a05:6a00:438b:b0:8e1:ee46:aec3 with SMTP id d2e1a72fcca58-8e1ee46b02fmr5350453b3a.19.1796714306028;
        Mon, 07 Dec 2026 23:18:26 -0800 (PST)
X-Received: by 2002:a05:6a00:438b:b0:8e1:ee46:aec3 with SMTP id d2e1a72fcca58-8e1ee46b02fmr5350416b3a.19.1796714305450;
        Mon, 07 Dec 2026 23:18:25 -0800 (PST)
Received: from [10.215.98.217] ([115.110.157.234])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13882c8asm7192809b3a.52.2026.12.07.23.18.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:18:24 -0800 (PST)
Message-ID: <f536ad39-74e3-4666-a3df-1c8d576e50be@redhat.com>
Date: Tue, 8 Dec 2026 12:48:14 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv7 00/13] kexec: Use BPF lskel to enable kexec to load PE
 format boot image
To: Ard Biesheuvel <ardb@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>
Cc: Philipp Rudo <prudo@redhat.com>, Pingfan Liu <atlarge80@qq.com>,
 Mark Rutland <mark.rutland@arm.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
 Jeremy Linton <jeremy.linton@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Simon Horman <horms@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>,
 Vitaly Kuznetsov <vkuznets@redhat.com>, Viktor Malik <vmalik@redhat.com>,
 Jan Hendrik Farr <kernel@jfarr.cc>, Baoquan He <baoquan.he@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, kexec@lists.infradead.org,
 bpf@vger.kernel.org, systemd-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Dave Young <ruirui.yang@linux.dev>
References: <20260322014402.8815-1-piliu@redhat.com>
 <20261011201325.GA918242@nvidia.com>
 <722bd9d8-5620-498a-a6c2-d9a1f498e0b7@app.fastmail.com>
 <20261020194719.4fbd4e4a@rotkaeppchen> <20261020183609.GI3008132@nvidia.com>
 <C1A88CB3-C096-4E01-8EE4-1403C26EAC04@redhat.com>
 <f6b0a24c-d12b-4e3f-acf1-d49a6093cbeb@redhat.com>
 <2ff8cd2b-96a3-4dd9-97ac-ecfe958b6346@app.fastmail.com>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <2ff8cd2b-96a3-4dd9-97ac-ecfe958b6346@app.fastmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1mclwIw-JIaQWwClVouJfUoNITdNoDYNab3dG3WqXwM_1796714306
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_231831_538124_A5393BC3 
X-CRM114-Status: GOOD (  21.49  )
X-Spam-Score: -2.8 (--)
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 07/12/26 6:56 pm, Ard Biesheuvel wrote:
> 
> 
> On Fri, 4 Dec 2026, at 13:35, Mukesh Pilaniya wrote:
>> On 04/12/26 4:27 pm, MUKESH KUMAR PILANIYA wrote:
>>> Hi Ard,
>>> Hi Jason,
>>>
>>> I've been testing and extending your efiloader-kexec branch
>>> (https://git.kernel.org/pub/scm/linux/kernel/git/ardb/linux.git/log/?h=efiloader-kexec)
>>> and I'm preparing crash/kdump support on top of it. Here's where things stand
>>> in case it’s useful.
>>>
>>> Your branch's base had drifted behind mainline, so I rebased my local
>>> copy of your commits onto current origin/master (3f963696da44). The three
>>> efi:/efi-libstub prep commits that have since merged dropped out on their
>>> own; the remaining six applied with zero conflicts.
>>>
>>> With that in place, I built the branch unmodified (rustc 1.99) and
>>> confirmed all four PE formats load via kexec_file_load(): bare Image,
>>> zboot, UKI, and UKI-with-zboot-inside. Each one ran its real EFI stub and
>>> suspended at ExitBootServices(), as expected.
>>>
> 
> Thanks for testing! These are very useful data points, much appreciated.
> 
> My local branch has already progressed quite a bit: it removes the page size
> restriction and some other limitations. It also permits the EFI loader to be
> built as a module, so that it can be removed after the kexec-load (the exec
> step does not rely on any of it). It also accepts CPIO archives serving as
> the ESP (with the bootable image at EFI/BOOT/BOOTAA64.EFI as usual) so that
> UKIs can find sidecars and other associated files
> 
> Another thing I intend to implement is kpkeys support, so that the memory
> that the EFI runtime can write to is limited to the allocation set aside
> for it. That should address some of the robustness/hardening concerns,
> although the [signed] payload does still run at the kernel's privilege level.
> 
> In any case, this needs discussion with and buy-in from a wider audience:
> distro folks, systemd folks, DRTM folks, etc etc. I personally think this
> is the way to go for various reasons, but I don't know whether the arm64
> maintainers share my enthousiasm.

Thanks Ard, that's great to hear and good to know the local branch has
moved on. I'd love to rebase the kdump work onto your latest rather than
let it drift; is it pushed anywhere I can pull, or should I wait until
you're ready to publish it?

The module-as-removable-after-load design actually lines up nicely with
kdump: the crash path doesn't need the loader at exec time either. The
staged image, its page tables and the resume trampoline all live in
crashk_res, and the jump at panic goes through the same cpu_soft_restart
path as a normal kexec so the loader module can be unloaded after the
crash kernel is staged and kdump still fires. I'll confirm that holds
once I rebase onto your module-capable tree.

The CPIO-as-ESP/sidecar support is interesting for the capture side too
I'll re-run my kdump matrix (bare Image, zboot, UKI, UKI+zboot) on the
new branch and report back, including a UKI-with-sidecar case.

kpkeys sounds like the right direction for the hardening concerns; I'll
keep the kdump path compatible with it as it lands.

-- 
Regards,
Mukesh Pilaniya


