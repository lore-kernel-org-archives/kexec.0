Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBED606A31D
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 07:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K6tfM/1p;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WSFN/n+V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M7tkCuSPpaJcx0r3dKTM3dIIGc9fRGJqX2eZFGtWHtc=; b=K6tfM/1pyID1Eqwd0k8JfT5H4d
	zuQXmBuk2gQ0oO8yxxfxStYJNigtCtIG4D31pLTBiBSTRPEysD8upFNM+wt58/dOwx3fBtdbKDZD8
	xM/uyn+Mr1FGMB4zLrpFIpgsCItfz1tWFLct2x6FJ3wktdRBuTEpKjXhQ0wftM2CiDR62VcZ6GIeh
	psHoI8JLFUOZtK/ATSs+kaBZYNa3NxwYUGTwOK7tl7ll4KWH12ivzsg2y7Mk2VUCtZkfE0+7D0l3m
	6vHYuosB6g+EAdpFoQ1Du32grnm4bmWpZQxX9aardFctWYwn72DQ6qYw/P29GWNQSMFphwlCTaB1u
	Q5StxTjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdj0v-0000000CmQB-2faj;
	Wed, 16 Dec 2026 07:01:25 +0000
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdj0q-0000000CmOi-1FsG
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 07:01:23 +0000
Received: by mail-yw1-x1132.google.com with SMTP id 00721157ae682-8b5c0d8a835so18132907b3.2
        for <kexec@lists.infradead.org>; Tue, 15 Dec 2026 23:01:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797404479; cv=none;
        d=google.com; s=arc-20260327;
        b=RftOfObN4OIr6/BoLLRNWgDOYqG1Yv9NdRalIuqGhBN03hlo8v8nSPqyukUm+fyiZk
         6CeuBDyZj0wDrx77N5mxsiDMXnPL3tO8mr3X9i64IpnSlLpOdZUXBC/PmnVYO39jrOqT
         JgNuuG6/aO/hJv5LlTzLMKaYWEhAIIF2mGL8RkHoK7dOqVTjz8dUKlOzg3ZE3rMS3ghu
         u05VEYmuunKl3mxYgCDQLl5b6heyKMgZ8j1WHv6JEAjjvUA0VYeQZXyP0O3rCn1hfpXk
         m2tSPjUccUOPp7mMiaOsPNllLirggDPAU4ik55FrBixbANtlva0nH1Ll7Z82BmxG/NBk
         OYzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M7tkCuSPpaJcx0r3dKTM3dIIGc9fRGJqX2eZFGtWHtc=;
        fh=pqoK4BD5dQNnhyENIiiEAAYsezAAfGLCch4VbPp6rYo=;
        b=sKv5aM6wrH12CuItmyT5BouRWuzlvvCihMmxaT3lKC8cQ5j/r6JgOBTrgFaV5+Ff6m
         Moz+xXtOgCxPElss8K+6meCym5j0tHOl/svfqNoK+ZirDvXfdmc8ikGSpqJEr2TAIRN4
         iq2mRHSUvXGO+9sG/MpPLUcUClTlDivDB+RpkSjjG8CToO+x3pxEh1+OnBN+30OwaDDQ
         IXG3DcTUUSgBNi8zWDx8loalhNcsxca3q5SQFllEhPhF84Xm9dBAkKMaCEhrh0cIr1tG
         XTw1s2lqguy0eYn8NkYRFIRyArTtVCscJdM9r3NitZuz4eA9Zn4GutvWXKwwU4e9Nmlx
         cv3w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404479; x=1798009279; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M7tkCuSPpaJcx0r3dKTM3dIIGc9fRGJqX2eZFGtWHtc=;
        b=WSFN/n+VmKV8iJ9ux3TYGnQBDLyoVI9ePcBiE7SBgAzn3com6j4n5aZ8dHBu7EN9Dq
         9DVN/9eKodv5p/ziZsmZeRve74hY+wRCb2YsU3aEq9CyujlysR6fnNAFW59upjLCRCqt
         EDH4aNN9+qM3ybL4euBQ8bMHtQ/aCezgMah7X1s8hfTyu+K4eym4S89aT7srakeuxR8x
         ULR67ZlZFwozYq65S/PT8cQIdwoFeayPqoh7PGWcGdcSVQ/WFlHkVOEuJ22w1pwW7nkX
         /Gz1ieBc6ugialPNq+lOI5ZD9qWrRRmmKcdl8Du8mHbKU8Fu2o47Z8z7Vs9Oc4WwOqpY
         HFsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404479; x=1798009279;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M7tkCuSPpaJcx0r3dKTM3dIIGc9fRGJqX2eZFGtWHtc=;
        b=kvXu+P04UQMeectNlFwnt0qDzhX8UtC7Hi/w2x2L6NTxxbmGSqsjpGz+7zMZZfhTkG
         +vJ1p2hero89Lo7EKjgD8DOruE8GJsmH3T0BShgO7la6cEcZ7K6QXDNtI6SzpFLweTEu
         hsFRTvcZ397lZ3Y2f2sQJRx+BxqSasV8B0MdUyzFD3Sm1UgXGpu+9NTjvLA8+BXgrwEg
         OJBQizwS2vLvCzJ/z5WpmRuHPEpNoyG+xTN5K2TrImZbCAdaJ5FCoSgc7ot4LEiJS35l
         f8n7wEMP310UKVP0h33TpTPCMGjqPdlXxkiee22oenFXWcNSZ1CngyAiqMy9JowmP9Eh
         f2Sg==
X-Forwarded-Encrypted: i=1; AL+hErE6B63f5Daw6lxJV+pD4W6MiFmR8LBgtg3pRJ1jMV+bVsErwCOrP697JWcmdufvBv2fhc+8vA==@lists.infradead.org
X-Gm-Message-State: AB4q+uH01xV+CKsZqT3Yqd0fVN7J8z7/JZJlz6Ri3VJwDrkWAcdXDNeq
	U0iWRa3Yw+CjJPKK//P/F0dXx7WACBqudSLcvni5+73CzU71hZ9/Z45JQx+G0nMyTnpHn/1B7Ai
	8nZ8YurcVEt8QMyIz6qsamngsV06wFug=
X-Gm-Gg: AZFdTZfxYw2WQErHSn2/caMn7qKjNS2kCaLf0X+uMFUAFyTwY2bIcPujxqqrNHXxd/F
	LYrRL1i38gDqJzoaF5pJAAZm7oe/V1GhjMQ+T2hsxN288J047KzpqF1l++HeCoB9NSYqtCHRHUg
	o5+4wlTOrIgG4wZJsa9WkI4IwsaFC36kB5PUiUoTVZbpnZhHeWnYMSoYHG9f6s9eqOst8ONhuH3
	A3/laq0nerSBKRZcfNV9uRFVgEtw/KmdWy3zT5knynE6Qus62NjANHyUDZZD081pCB4Ayqq3AHp
	LGJX9rN5JIKmoqfIvoAQ5ddb1EHUzCeEceZQmNTrW8oTW8OklvMTGPG+WbixBaFrHpnnG/0zmE9
	yTNPH7WpJb9LgD53iHskus2dVCA4+dUeyWIU6fvQv3NcXZUiydEfUt5M=
X-Received: by 2002:a53:d016:0:b0:677:d023:49e3 with SMTP id
 956f58d0204a3-680a44ab6e1mr592279d50.65.1797404478739; Tue, 15 Dec 2026
 23:01:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <66478b7e-d265-4842-b20e-76985341fb56@kernel.org>
In-Reply-To: <66478b7e-d265-4842-b20e-76985341fb56@kernel.org>
From: Jin Jo <jinjooo0321@gmail.com>
Date: Wed, 16 Dec 2026 16:01:06 +0900
X-Gm-Features: Aa3M54p72rackUrJA2ms5pSB90KEEftgUNCK89t8nG2UmqPuu9COKCC6b-bsAr8
Message-ID: <CAJBmuSizR_UREyFTY-rcRpA0D2Wj7LaCXZTJD3hmdcCJkGjP3Q@mail.gmail.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
To: david@kernel.org
Cc: tarunsahu@google.com, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_230120_902094_A1EE3224 
X-CRM114-Status: GOOD (  15.86  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,


> BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
> movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
> unmovable memory?
>
> Or is this really only a CMA problem?

This does not appear to be specific to CMA.

A similar issue was reproduced on an unmodified v7.4-rc7
kernel with CMA disabled (x86-64 QEMU, 3 GiB RAM, one NUMA
node, movablecore=1G, no swap and THP disabled).

After anonymous allocations fell back to ZONE_NORMAL, the
initial allocations in ZONE_MOVABLE were released. Memory
pressure was then induced through page table allocations.

All three runs hit OOM during an order-0 page table allocation.
The last complete samples before OOM showed:

 - ZONE_NORMAL free:               2-3 MiB
 - ZONE_MOVABLE free:          953-966 MiB
 - Tracked anon in ZONE_NORMAL:  ~500 MiB

No migration of the tracked anonymous pages to ZONE_MOVABLE
was observed via /proc/self/pagemap.

Georgi recently proposed an RFC [1] addressing a similar zone
imbalance after memory hotplug. The above reproduces a similar
imbalance without memory hotplug.

[1] https://lore.kernel.org/linux-mm/20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com/

Thanks,
Jin Jo



On Mon, 07 Dec 2026 10:36:42 +0100, "David Hildenbrand (Arm)"
<david@kernel.org> wrote:
> On 12/3/26 18:58, tarunsahu@google.com wrote:
> >
> > Hi all,
>
> Hi,
>
> >
> > I would like to start a discussion on whether migration of movable
> > memory to CMA area support is useful for others or not.
>
> BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
> movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
> unmovable memory?
>
> Or is this really only a CMA problem?
>
> --
> Cheers,
>
> David

