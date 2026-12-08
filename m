Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F99606A33A
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 21:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yGE1TAVy;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=b6AnXBMS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cn+AaOdC1CPI91eOaD0bm3v+hzl2PiLeP7K1mOE7Me0=; b=yGE1TAVyAgR09qx8U8kvT+4J1M
	iVhe1KUvi9KzeaxjByUWw/lHCwzB4tYw7UbA/Fo8ux5ClGx3XJT2mpqCAD1UpbrjzdnKFO6BjTdkw
	c4ZPR1kOzB3KL5mavjImC/t8RikS8V9YRPsv4Kt0s1LehyI7xJ2A3L/dXxJERDQoSwLcbHG/AopH3
	DNzMFEq7NhPfbpq2xvDIwqOD+vVDEYFFQ2PX4ypy1b6lLw24x3wwydYjfXkIGNKvFX6Jf/RBcTqU+
	XeTEQWM0W/LU3X3SA2LUCYxAZy0gpM3qETAdfEHROjOiDrbJCZol14bG3TXFr204A8LppI6KKcbt8
	p2ytq2yA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2tL-0000000ARMb-44TR;
	Tue, 08 Dec 2026 21:38:31 +0000
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2tA-0000000AR8G-0eR2
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 21:38:21 +0000
Received: by mail-yw1-x1131.google.com with SMTP id 00721157ae682-8b10d24345dso667427b3.3
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 13:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765899; x=1797370699; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cn+AaOdC1CPI91eOaD0bm3v+hzl2PiLeP7K1mOE7Me0=;
        b=b6AnXBMSJ5IWzJVyWzpMzewJyVGiOpNo5LpD/pm3FRbkIBDiOzygHDbdi6MBBhs2xj
         z+jZMTuWQVO5hEvmVaIksVDww1Gr9XypDgtXMLq6a6J2Tt7tnMg4+mV6hymmOueaZrVz
         poUJdMGz8Iy+7/JC01AwkzYLq+/q1qKUwFpY4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765899; x=1797370699;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cn+AaOdC1CPI91eOaD0bm3v+hzl2PiLeP7K1mOE7Me0=;
        b=Uc9Dz+fxujMWUJ+TL3aOAS/HetVNAu5IEvlXKfsXiWO0rm8e0haexuQS5IcIDuinG4
         ITTLkhbG7kE//0q9/qOjasGdsz71Cbd3zjhGRmIj6g0JHidsKt0H+NQa8GycbXjPPGu7
         vafc299Qo2Bp8B0I1SbOJDp8b5gq+ZhdLYzcg6CxYxLKqU/rV5DnBTzAmTGeeFg2+2aQ
         UDmR8KOKtV5IdxHhFfGwUTvXwS38Na4dCCfXr/Xj56uc3rP2meYhTiGBxk2F9CU7xKlg
         1RTkErszQ6pK05bNKvcjCRvfsa70tLXK35Gps+uudE6r9rovZcpGy9tSIovCUkAI1QWG
         ierg==
X-Forwarded-Encrypted: i=1; AL+hErG3i7HaeEDy2Ff8PWXbZGAMsoWCcC4/Q5vYelzKqTgRKTAZpDiRqfcbo2Homk8ebrEZLZxlJQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHoj+cLLQlC1WCsijjU0O6yTnIEvhBo66jMX/Ne1hObAVvqsG3m
	M6fflSJstAfgylNJ6XIJdGNYdTN1vAAO6GDTZQDjAMceyIjuObVLrbqmPsCOVc2EYvc=
X-Gm-Gg: AZFdTZeUQ0BJRDxn62MdUgkbI73RiacKgKviWOxxBYd+m7Otci6N4WDHpz9PbkkOKFa
	V/62jifHOamYdhIDmqPGY74vNxEtvPAULZ3tPzS+3iws0rrV5txzYMDouR6u+kX8xO9gPRg64sp
	AaDE+6B9lthKdxZ6BQM6M6bgp8uHTfyB7LpBujmFZkYZeJYCwC67RxFeodQykEzP724Q7ZGvVc6
	HAPYY2ry5Ld3NeAvCr6Xa/5nAnPXDAfZ6PA5NgbF5fiNSO+v+eJTrrJgzwrwbRGUorzSZ4Gjjma
	HYNKIJM2XfrFdXNrwoKDMHQu0qEbNWIAR20ZGWDxk5PM1gccrrniL6/dh6AZ7+FMFZiJe+Y0KhG
	HqV6VC2lxwJ/DEzCEpZ6iW6O0kUcYyBGLEG2VDyMUTYqSIuiKF1/UPSY7KevswfDEFhDRyCkuR9
	0yD9PBSEGUKePcqVC9mhWDJIN44YEQPkVCfvvHKcE1u7pVIjU3CL6aw0Az7cGM2MQsPzFUvko7I
	vu9PbgOb9n18PRFO/yFK5DOmK+xzeFuDGmDO0W2Ap8D2nNe7JpUg45xrYdsibYwh7jEkGlaVCcm
	t+3KrUUgGb+0FTd5OO+knP759ZtZEIj9Q+vmBKWCimebBP8jj/f0PMVGcuo9lLQsUoQW50cHHK8
	whDEU9G7c0Y91RphQlZiyzxje1b7ohd0Dwd8zqnhgVmvtD2T/4mzYM5ZBc00TBP97SLaa/72MHe
	ijIGhSIhSPNB0kMp3tqTXf2zgYOLI42haCaqr/RwhSmnNKmu0AAHCj5SKRD3V0y6S99arG5TN8m
	FjxNxxaAL2p7c2netE=
X-Received: by 2002:a05:690c:6d84:b0:8b3:500a:99e4 with SMTP id 00721157ae682-8b735a43981mr3527747b3.16.1796765899193;
        Tue, 08 Dec 2026 13:38:19 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736675752sm1573417b3.16.2026.12.08.13.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:17 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:15 -0500
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
In-Reply-To: <axddnIkRAqLNROH-@fedora>
References: <cover.1796675686.git.chris@chrisdown.name>
 <6bb98c3aebf7c7fe676f688283f05a595ee3ebea.1796675686.git.chris@chrisdown.name>
 <axddnIkRAqLNROH-@fedora>
Message-ID: <axh4x0v09kkbZT4C@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_133820_209878_1E9C8384 
X-CRM114-Status: GOOD (  15.06  )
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Baoquan,

Baoquan He writes:
>Wondering if above paragraph should be put into cover letter or
>somewhere else.

Sure, I'll move it to the cover letter in v3.

>The patch is good though, it adds back a corner case of the fixed base
>behaviour. I am also thinking if only patch 2 is good enough to unify
>the behaviour on all ARCH-es, but not specialize one on x86_64. Anyway,
>I don't oppose patch 1, and will see if there's convincing reason added
>to make it necessary.

The main reason is that it's a regression for x86 users. Up to v6.6,
x86's reserve_crashkernel() asked memblock for 1M alignment when given an
offset, and only used CRASH_ALIGN when it searched for a region itself.
So a command line like crashkernel=256M@1000M that worked for years stops
reserving anything once the machine moves past v6.6. With only patch 2
they would at least be told why, but they'd still have to go and change
their config.

arm64, riscv and loongarch already used their CRASH_ALIGN for an explicit
offset before they moved to the generic code, so x86 is the only one
where the conversion changed which offsets are accepted. In that sense
patch 1 keeps each architecture where it was, rather than giving x86
something special. As far as I can see the 16M for an explicit offset
wasn't discussed when x86 was converted, but please do tell me if there's
context I'm missing here.

I'll put this in the commit message for v3.

Thanks!

Chris

