Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5097F606A321
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 22:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tiVZO+UR;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=OVcim0b0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c4oHwEKRDcA+vgXrdvl3YrmOLyJ9jpLJ9c+CmThukrg=; b=tiVZO+URq0haP14LD5gBaPU23N
	WVrGGxxp5IsOPoEM0N7gIudCdQWd//BMCGK5UWGCTWf+omDtiOfvbCNDUWODa4/ol6rWuOW3kcfZY
	5EaW2bVWpOSP5W2tLiafkr92i8wmoX7m+Vs+NP/XuEWQYY48MvSWIhd8xJ9W/l8JVg+/Vhi3oD51x
	e2STp30EAC9dBi9x9dfepjMGy+PSEupuNZKvA0jJXqMrYL8dHClXfl35ahrleyF1xE2OhV9RonrFT
	MHFN4GUhGD2N4z29Yh0tKiMWQfYqD2aainC5a8L3OotGY31FjXh1MWzCwLc1LK10JCU0pH/p1PQFh
	r10t4WLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKlE-00000004APh-2QvC;
	Sun, 06 Dec 2026 22:31:12 +0000
Received: from mail-yx2-x06.google.com ([2607:f8b0:4864:41::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKlA-00000004AP8-39M3
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 22:31:10 +0000
Received: by mail-yx2-x06.google.com with SMTP id 00721157ae682-8b4cc095c0bso7660327b3.1
        for <kexec@lists.infradead.org>; Sun, 06 Dec 2026 14:31:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596267; x=1797201067; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c4oHwEKRDcA+vgXrdvl3YrmOLyJ9jpLJ9c+CmThukrg=;
        b=OVcim0b0RyknTkUqZ8NDwTCDeAN3GiWAFTATf0ULJiLlVNeyX3m0rTDf9/vtlwPoPx
         Co8Dsg4AgLDWLcNnTiAiLMjLtxJJe9srZIOux+IcQNbrtRLYxsLmgfznCbNaYuNivPgG
         9Qri2I4XXdGSdiyllIHkI2c+YIIY6CZlM1KWA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596267; x=1797201067;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c4oHwEKRDcA+vgXrdvl3YrmOLyJ9jpLJ9c+CmThukrg=;
        b=eZF1Fwy2dwr2WZGS4lCdTH7AAszeNuLzR1SFPgrYCb1u97k27fpStFqwN6rHhxwFLq
         R0qAnTJFK0P21OU7lOC6ofNGaxaP97+rY8vAegLi04E6bSZQvLq7smLBp9NUbhx96ebY
         beJxneKTsXu4SVOQm2C73rFo23Z4iN7C9EuX2XPHfeuoOX9lDOSdYbQj12jTeAGk5/hh
         ChG5NfeNF7phC4/UeTWzxk94cFPCq7pvgWiRm5coHMVxWvV5Wkct6e+ub6qYKGJQ2t1A
         9qd0WbBLSmuXCd92UkYW99fqkecdHewy5/IgDBVJswNCXeDHCPifhtXfPyJZgHB64gZD
         8hTQ==
X-Forwarded-Encrypted: i=1; AL+hErEt/+V35+Vr5Cwv5qgrMmHo0tpdN4Iv53kxyrNxszbMylFEWolzs4lD9jOAK31LgbhInACslw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHkID3SUVjbsFOpB6XYtUIJqWLCU7J8zRNXd9MmY09q4GJQrzTe
	okbH5Kkjo9izDdgM0PkWSYeZcfwX91zVNY/AxFliBODkc09pKlS1QOAm9Y5eq4jmoSw=
X-Gm-Gg: AZFdTZflvSd9ef9XeKeQCO7HXLZZrswaZTlwvvqEj5XArBNkIJrgFLXYlHSrxuHIIQV
	OPNpCEoajVMVi020cMM9PS/6mUR77Mx47lSUkPn8voNqVRnJQOtMBobgtJoQoKsxahAF845SX8i
	/IcfV777CE4W2Ampv8VPNGsPoR/aotjp95xXZ5G/3xBJrWWryMLLOU04PVRxlbU3vnyjexqkdAm
	X0MfJFHaYFgb5q8in7ZK3dyIqXNAHx2apJCZw1xtjRIe6HsMr9z1TTWnKlkTirJkG5msA3ReG2E
	+LrT+GN1Mg35xiT0i/10Hw7INlAtHYAo/vEUl+9ATHhQ3Pfj19dxOFz2wjncQOXF5isYYd6jawq
	PzEPUK7UntU9fsvoYK/61wtef10nSAdkZ9nMC+JFzf6eIcrr0IxtMKcjsG7uAiNIYv9q2LrUTG8
	9b0yi4iBHU8CooGYv217vLRBB1jFx/y43/QSsdO1spwwTXcaqBCJkb0lcpvWdzkdkrsgu0VYBWH
	7zQk3qTqTAfWA5i1Qm5kGD4wgfo/Jak1C6L5KVVDWt4UlSndO/JbZIn+LZUtRSWNER+xCYDsAwP
	1byvXFzM7xXbHc+x5ee/VtI9SUgfcmvBxjiWGpSZAmOVwvQ6puKsEKp4riHPAxHTsEHq4xrshXk
	l9/k3+Z14ia0+tCTN84I/ElZLoP2hKnxmyqwiThZ+ySGe3UUGCAh+9dfj99jEorCwEkTmQY2Ya/
	nmlYVmijzfp13qUW9w36pWtWKgJn3PnPb/0Sj6aslXVJ8KoK4un8vlSZLqb1sAsTMcHKF9HPSWR
	ytRVy2uc5rpPe8YfxULIqg=
X-Received: by 2002:a05:690c:dc4:b0:8b0:a8cf:f442 with SMTP id 00721157ae682-8b660de1a2fmr30493817b3.64.1796596266935;
        Sun, 06 Dec 2026 14:31:06 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050e5sm37662567b3.1.2026.12.06.14.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:31:06 -0800 (PST)
Date: Sun, 06 Dec 2026 14:31:04 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Samiullah Khawaja <skhawaja@google.com>,
	Tarun Sahu <tarunsahu@google.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Alexander Graf <graf@amazon.com>, "Andersen, Tycho" <Tycho.Andersen@amd.com>,
	Anthony Yznaga <anthony.yznaga@oracle.com>,
	Baolu Lu <baolu.lu@linux.intel.com>, David Hildenbrand <david@kernel.org>,
	David Matlack <dmatlack@google.com>, "Heyne, Maximillian" <mheyne@amazon.de>,
	James Gowans <jgowans@amazon.com>, Jason Gunthorpe <jgg@nvidia.com>,
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Praveen Kumar <kpraveen.lkml@gmail.com>, Sagi Shahar <sagis@google.com>,
	Vipin Sharma <vipinsh@google.com>, Vishal Annapurve <vannapurve@google.com>,
	"Woodhouse, David" <dwmw@amazon.co.uk>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Chenghao Duan <duanchenghao@kylinos.cn>, Zhu Yanjun <yanjun.zhu@linux.dev>,
	Sourabh Jain <sourabhjain@linux.ibm.com>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: KHO bootmem without pre-reservation
In-Reply-To: <2vxzmrqmtt86.fsf@kernel.org>
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com>
	<axB_E-nx98Y57s8q@chrisdown.name> <2vxzmrqmtt86.fsf@kernel.org>
Message-ID: <axXiKILnxEX0Hz5P@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_143108_804712_0D31D73F 
X-CRM114-Status: GOOD (  15.16  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pratyush,

Thanks a lot for your thoughts on this, I appreciate it very much.

Pratyush Yadav writes:
>Why? What exactly breaks due to bootmem size? Did you try with Mike's
>sizing fixes?

I just sent an email going over this a little in my reply to Yanjun [0].

>If you only do large preservations primarily, like 1G, this idea isn't
>too bad. With a large number of 4k allocations though, the performance
>really starts to drop.
>
>For the VM use case we have today, I think that is fine because most of
>the memory is in 1G pages anyway. But other use cases that need 4k pages
>might suffer.

Our key users are VM hosts too, but guest memory there in some cases is a
shared memfd faulted in on demand, not hugetlb, and shmem THP is generally
off, so it can definitely consist of 4K folios. So we certainly need to be
mindful of fragmentation.

>Yes, if the changes are simple enough.

Thanks, I've just posted an RFC [1]. With it and Mike's fixes our 64GiB
hosts reserve about 2.8GiB (twice the 1.4GiB in [0]), about 2GiB of it for
the memmap, which makes using KHO quite a bit more realistic on our fleet.

As an aside, the next kernel only needs bootmem for the memmap if no block
is free of preservations. I did a brief test with a 4GiB guest with the
node's area set to 4MiB and the next kernel booted and took 46MiB of its
64MiB memmap from a block outside bootmem.

So as a first step towards discovery as the primary source, would you take
leaving the memmap out of the sizing, with the old kernel checking before
kexec that enough blocks are free of preservations to hold it? Its size is
known to the old kernel, unlike the rest of early boot, so it looks like
that might help here and not be too finicky.

>Here's one thing to try. Currently there is a single global bootmem
>allocation. This means on NUMA systems, one unlucky node gets the
>allocation. This node has more CMA memory than others, and is more
>likely to run into memory pressure. We could spread the global bootmem
>evenly across nodes to reduce this a bit.

With Mike's fixes there isn't much left to spread :-) A 4GiB guest with two
nodes reserves 364MiB, and the global area constitutes 4MiB of that.

I _think_ I should be around for the 14 Dec call, but if not, I'd love to
discuss it on a call in the coming weeks, holidays notwithstanding.

Thanks again for all of your thoughts!

Chris

[0]: https://lore.kernel.org/r/axTNg2I4HQ0QUmOm@chrisdown.name
[1]: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name

