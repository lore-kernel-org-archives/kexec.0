Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58682606A31F
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 06:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z07u9fU8;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gsRRyvio
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aYjlhqw+ABoZYmjPxTvcqsMGqUTMPU0/U3LALD7OWqk=; b=z07u9fU8qXw8OI
	GKoLdoGN0dqbmRtGqO7HfV5Ph557gEaUiMxHt5bzcQC138T0jeUv8kUf/W8cNto2O3gwqqFWEIDg+
	d0NgNfctGR+gWJvqxtZd1NZzMp9NHdNNaY4IbZh6p2W8XMghnh31RRrqey5bj9Ax9E5obctGE9p36
	qOUZGB89h9oconGqxy+nTJe8YkcCM+nWx9jZIu5zF1wjIyZqQTlnyJtCzd3LBa4JaVhq+8RId7bOa
	dN+Y8/UUg0AwuBn7J6RVhPYtJgYh8OAPAFrQM0TMQGUdOnAqV3+9+H3Bxc1qDNDoaTLvhMQ7Dtcuz
	/Lf1gSpA2KQPkoeMZLTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLt1-00000009iD8-45U2;
	Tue, 15 Dec 2026 06:19:43 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLsy-00000009iBs-0bJ7
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 06:19:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797315578;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aYjlhqw+ABoZYmjPxTvcqsMGqUTMPU0/U3LALD7OWqk=;
	b=gsRRyvioZh28+wth03pncT/yZwFtKVqN6PxdGDFnU5FN93eYjsFLZ0g2xzUg3INF7qOIo6
	xObf04mgGNEyEktnAbmZssYQVLW8j3w1zkTJpof+ko9IQJCPjLsweVmT1iUOXimpRRMQ40
	Y1bwgxtJ57FC4r1vWceC6lepkvNEmVw=
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-133-VvnKB6qgMjGRNSRgpYwulA-1; Tue, 15 Dec 2026 06:19:36 +0000
X-MC-Unique: VvnKB6qgMjGRNSRgpYwulA-1
X-Mimecast-MFC-AGG-ID: VvnKB6qgMjGRNSRgpYwulA_1797315576
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso396997a91.1
        for <kexec@lists.infradead.org>; Mon, 14 Dec 2026 22:19:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315576; x=1797920376;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aYjlhqw+ABoZYmjPxTvcqsMGqUTMPU0/U3LALD7OWqk=;
        b=o71kf8O19SXpiGs0D9TtXsDftfPXYK2LJvkWerYQxG5q1lP+Fi7bx3u0L5pjgkJvZF
         ZluO0J6f8Khpa6ewnLQeeGNkPr73k+/rL4sAnuFkEHt3+vR5FVWFp4619e+p6i9w0qPa
         9H8xik1KAc72A3xolkSrPEVxSIQoFDp0la9mjClxZjlIcGW3lry5QUKw5uoY6ogO0OtE
         mjiPEtRkWWn04MVYJ1OSsIRWd1x4oppkPVI04KnlPzPNVRrTHM5MykYZza3gY3gaCqux
         A3t0Xcwf8c/O5Z3T3QGhzvOQecOH5LfkPKWF2tpjdhc14JmQivPupuny1tNZ/CtOX17g
         BiQA==
X-Forwarded-Encrypted: i=1; AL+hErE0BMlsn/M/tcNbJWVmMA3dYmE9kavroc8SysQZzM6a/amIpz8MjXuV0KOoKYbjPWD1TZIPaA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEVY5o7FiWJIl0whybl3tuM3Rs6jEE8LPPfVXIcRD3I5amsJ5j9
	B8Pv20FtbJYv/YHvZCgy7VgxchMxKlWOPIbSDi7du2oA5Cd/lmwblvX+kbW3W/JDQRtwTVl0hgV
	EPEfQklOxGJkmtFlGrt7v8OWij0pQK83E+JWGL+8XuMqKItmczTFdYhSmE3CHSA==
X-Gm-Gg: AZFdTZcSYBAWRknSGFOyWlh+0dJ+afN9m7czzpUQxwKbZZrOQqFZ6Y+c+mz7EGrKT8m
	43l5j5DjbRb1BeSPyARWWWdt9edf8ieeSQq6KPUxlvyJYzWOkw1XnPxxQ3XXSqC7IPQWzUsXaMO
	DSBPJZA/zWxeXF5fD5G5W7l80m9fpn3cktK12+TmMfYcG2oeeRbHNOpmIqAEdpLbwhOaIWSB6nT
	aByogkhNPacSyWYyKKkkMyLtrmVf0GvPVMBrFyP7II/Oy58Hvg/mka5Mf8iA6Ops0p0XNj2W21H
	jHtgsChtsS9YyBaIYo87nUAEpLPLJ5+fpPlVcb8P9sRz7NXjhY4ev/0FOYGJphsy9ZrhbRChIHh
	c/wH9Dww0Byy+/S7mLbHYve1UlRRNllp1tyZKnSg6CrQAEIVOEUqWYQnMGXlUJ/+e6MLyeWaVm6
	juixBxInbmOhnVHgMhYa4bx+ybcgoUDUDMklt1qwuOVjArv/Vp02SWnXk=
X-Received: by 2002:a17:90b:4f90:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b8ea02cb14mr6684736a91.42.1797315575515;
        Mon, 14 Dec 2026 22:19:35 -0800 (PST)
X-Received: by 2002:a17:90b:4f90:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b8ea02cb14mr6684707a91.42.1797315574738;
        Mon, 14 Dec 2026 22:19:34 -0800 (PST)
Received: from ?IPV6:2401:4900:1f29:b5c5:b0a4:46e7:3e87:8cb1? ([2401:4900:1f29:b5c5:b0a4:46e7:3e87:8cb1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm13293259a91.2.2026.12.14.22.19.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 22:19:34 -0800 (PST)
Message-ID: <d853ad68-cf18-4d94-89a2-d1a137a6693d@redhat.com>
Date: Tue, 15 Dec 2026 11:49:25 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/4] powerpc/kdump: Support high crashkernel
 reservation
To: Sourabh Jain <sourabhjain@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
 maddy@linux.ibm.com, mpe@ellerman.id.au, ritesh.list@gmail.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com,
 hbathini@linux.ibm.com, mahesh@linux.ibm.com, adityag@linux.ibm.com,
 venkat88@linux.ibm.com, stable@vger.kernel.org, haren@linux.ibm.com,
 kexec@lists.infradead.org, baoquan.he@linux.dev, pratyush@kernel.org,
 akpm@linux-foundation.org
References: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: qNj68wYth2AecnL-4DaRwx-egQi7dnkaSlFl2MHYRUU_1797315576
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_221940_268591_C7D2D4A7 
X-CRM114-Status: GOOD (  29.84  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sourabh,

On 14/12/26 2:05 pm, Sourabh Jain wrote:
>  Content preview:  Add support for reserving crashkernel memory in higher address
>     ranges using the crashkernel=xxM,high command-line option. With this feature,
>     most of the crashkernel memory for kdump is reserved in high memory regions,
>     while only a small portion (64 MB) is reserved in low memory for RTAS usage.
>     This helps free up low memo [...] 
>  
>  Content analysis details:   (-2.6 points, 5.0 required)
>  
>   pts rule name              description
>  ---- ---------------------- --------------------------------------------------
>  -0.0 SPF_PASS               SPF: sender matches SPF record
>   0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
>  -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
>   0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
>  -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
>                              [score: 0.0000]
>  -0.7 RCVD_IN_DNSWL_LOW      RBL: Sender listed at https://www.dnswl.org/, low
>                              trust
>                              [148.163.158.5 listed in list.dnswl.org]
>  -0.0 DMARC_PASS             DMARC pass policy
>   0.0 RCVD_IN_MSPIKE_H5      RBL: Excellent reputation (+5)
>                              [148.163.158.5 listed in wl.mailspike.net]
>   0.0 RCVD_IN_MSPIKE_WL      Mailspike good senders
> X-BeenThere: kexec@lists.infradead.org
> X-Mailman-Version: 2.1.34
> Precedence: list
> List-Id: <kexec.lists.infradead.org>
> List-Unsubscribe: <http://lists.infradead.org/mailman/options/kexec>,
>  <mailto:kexec-request@lists.infradead.org?subject=unsubscribe>
> List-Archive: <http://lists.infradead.org/pipermail/kexec/>
> List-Post: <mailto:kexec@lists.infradead.org>
> List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
> List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
>  <mailto:kexec-request@lists.infradead.org?subject=subscribe>
> Sender: "kexec" <kexec-bounces@lists.infradead.org>
> Errors-To: kexec-bounces+mpilaniy=redhat.com@lists.infradead.org
> 
> Add support for reserving crashkernel memory in higher address ranges
> using the crashkernel=xxM,high command-line option.
> 
> With this feature, most of the crashkernel memory for kdump is reserved
> in high memory regions, while only a small portion (64 MB) is reserved
> in low memory for RTAS usage. This helps free up low memory for other
> components that require allocations in that region.
> 
> For example, if crashkernel=2G,high is specified, the kernel reserves
> 2 GB of crashkernel memory near the end of system RAM and an additional
> 64 MB of low memory (below 1 GB) for RTAS to function properly.
> 
> Currently, this feature is supported only on PPC64 systems with:
> - 64-bit RTAS support
> - Radix MMU enabled
> 
> HASH MMU is currently not supported because kexec segments are loaded
> into higher memory by default when using high crashkernel reservation,
> and HASH MMU does not support booting kernels loaded at higher memory
> addresses.
> 
> To support this feature:
> 
> - CPU feature discovery is moved before crashkernel reservation so the
>   MMU type is known before selecting crashkernel regions. (Patch 01/04)
> - RTAS argument handling, allowing RTAS to correctly return to kernel
>   addresses above 4 GB. (Patch 02/04)
> 
> This patch series leverages the new firmware capability property
> ("ibm,rtas-64-capable") to enable 64-bit RTAS support and significantly
> changes RTAS call handling. Feedback is requested, particularly on the
> overall approach and implementation of the 64-bit RTAS support.
> 
> - The approach used for enabling 64-bit RTAS support
> - The handling and conversion of RTAS arguments for 64-bit RTAS calls
> - The RTAS call flow and MSR handling in 64-bit mode
> 
> The new DT property "ibm,rtas-64-capable" is currently not described in
> PAPR.
> 
> Changelog:
> ----------
> v4:
> - Do not introduce a new device tree property, linux,rtas-64.
>   ibm,rtas-64-capable property is sufficient. (02/04 – Haren)
> - Update the comment to clarify that the first memory block
>   added is usable memory. (03/04 - Haren)
> - Rebase the series on top of v7.4-rc7.
Sashiko has flagged several issues. I haven't had a chance to go through
all of them yet, but some appear to be legitimate, could you please take
a look?

> 
> v3:
> https://lore.kernel.org/all/20260824081202.264913-1-sourabhjain@linux.ibm.com/
> - Fix minor format issues 1/4
> - Handle the kexec where prom_init() is not called 2/4
> - Single API to find high crash kernel support 4/4
> 
> v2:
> https://lore.kernel.org/all/20260708143357.673251-1-sourabhjain@linux.ibm.com/
> - Detect 64-bit RTAS capability using "ibm,rtas-64-capable" instead of
>   relying on instantiate-rtas-64 failure handling
> - Add proper 64-bit RTAS argument structure conversion and return value
>   handling
> - Add dedicated 64-bit RTAS entry path
> - Read the actual "linux,rtas-64" DT property value instead of checking
>   only property presence
> - Simplify rtas_64 initialization and tracking
> 
> v1:
> https://lore.kernel.org/all/20251027151338.819957-1-sourabhjain@linux.ibm.com/
> 
> Sourabh Jain (4):
>   powerpc/mmu: do MMU type discovery before crashkernel reservation
>   powerpc/rtas: Add support for 64-bit RTAS
>   powerpc/kdump: consider high crashkernel memory if enabled
>   powerpc/kdump: add support for high crashkernel reservation
> 
>  arch/powerpc/include/asm/book3s/64/mmu.h |  1 +
>  arch/powerpc/include/asm/crash_reserve.h |  6 +++
>  arch/powerpc/include/asm/kexec.h         |  1 +
>  arch/powerpc/include/asm/mmu.h           |  1 +
>  arch/powerpc/include/asm/rtas-types.h    |  8 ++++
>  arch/powerpc/include/asm/rtas.h          | 10 +++++
>  arch/powerpc/kernel/prom.c               | 29 ++++++++------
>  arch/powerpc/kernel/prom_init.c          | 17 ++++++--
>  arch/powerpc/kernel/rtas.c               | 48 ++++++++++++++++++++--
>  arch/powerpc/kernel/rtas_entry.S         | 17 +++++++-
>  arch/powerpc/kexec/core.c                | 51 ++++++++++++++++++------
>  arch/powerpc/kexec/elf_64.c              | 10 +++--
>  arch/powerpc/kexec/file_load_64.c        |  5 ++-
>  arch/powerpc/kexec/ranges.c              | 22 +++++++---
>  arch/powerpc/mm/init_64.c                | 26 +++++++-----
>  15 files changed, 200 insertions(+), 52 deletions(-)
> 

-- 
Regards,
Mukesh Pilaniya


