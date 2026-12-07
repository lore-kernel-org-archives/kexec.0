Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD580606A334
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 10:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fm2f5/L6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asJmLSSy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=06CZm4SuOmgk5IBNUgyWAk4qUXEsSzACqX35frqvArE=; b=Fm2f5/L6cEAc8/
	2YhLdBGVpjDGO/hQ3n5FfxNZZKCs3G7sn1dwnDTO2xU8Eh2jt2vWJVFGv9r9eCJAAXzhlROR1xXuH
	r/Zfl6zlKvBnva5bP4UjhzlCQDRTJIPUPSxnqccWrTwvhOUY3dT3CfCi1/Om4V7dhC4xskdVJLRV+
	PnCdduZeHubSyacxuDscCDomx7Ytn9nCjtZAjj3RsXcH93Qu3Oq8Hq7M0bKLjMWTVRXT09n1caBAo
	cn3J0keN5vo8/vjitrgETe37ffBLTggT+XuKWYtqsOCg/VRGH5Mwgp25mQRBJXr20K0tjQVzG1eVH
	Plvs35Sn0dZS5TSfE+bQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVoZ-00000005DkF-1ctF;
	Mon, 07 Dec 2026 10:19:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVoY-00000005Dio-0NrM
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 10:19:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6B75944FFB
	for <kexec@lists.infradead.org>; Mon,  7 Dec 2026 10:19:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5272C1F00A13
	for <kexec@lists.infradead.org>; Mon,  7 Dec 2026 10:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796638761;
	bh=06CZm4SuOmgk5IBNUgyWAk4qUXEsSzACqX35frqvArE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=asJmLSSyILzGE0SeP2Ghn/Qm4ivurVYiVg7Mz4TocLHbCA/SRysLzHFHFtL0M5i6Q
	 /kiB4tjpepYVft04kswByclO5REvu4VJlDidwT/+bzGWrSm1qJgQCnqY9EZSdj2zxA
	 6oLf6oc4bEAhqvqjGwTGKyF9TOf3mZBMkMeQzmX8c7zBOoE2vQQaf0ccMNFs7jkAnk
	 XoEILejCpySZheBAV+3NNUoo0bnqb0XUo6QJ9i04HgtEvpUwxjt4sLU45NOl+PSX/B
	 GU/eEnlkCKPp86SjLRc/dklq4yGa3U5diTd3C0N9VDp07Vrk2iZD9Q3IhcIEtXnS7I
	 7gh43YtJiktrA==
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92110499585so29744856d6.0
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 02:19:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEYD8cRwm+HMCDJRTNnSvsh4R0mAQwgn8bg+QMg+Dr6/0A9VaJFieZoHFfAiz8OIXwf/7PrGg==@lists.infradead.org
X-Gm-Message-State: AB4q+uE7fiRxzXSs30sC1g3+g/MMq48slrjaQK2cev5l0fA4jZ8vooB8
	qdrYeD0WvUhZUO0rH8NuTAkhVvuCRQxEOggNQitcWsJqD3WXLgGLVN0kUVajBTbnq8Qc5lJ6fzG
	kgsxOxv4dmxwu6L0xBuZ4VBYClFH21yw=
X-Received: by 2002:ad4:4ea4:0:b0:921:dfc6:5f43 with SMTP id
 6a1803df08f44-921e23b0815mr155166776d6.7.1796638760631; Mon, 07 Dec 2026
 02:19:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
In-Reply-To: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 7 Dec 2026 23:19:07 +1300
X-Gmail-Original-Message-ID: <CAGsJ_4yz==eroo6ioGnPDNW2n8Fabg8xW1QBBb=7WNOTHO6ENg@mail.gmail.com>
X-Gm-Features: Aa3M54puEXoo7Iot8674uM3A369nuV9rYLtVRmTSDjpvh5a3jYNLkEb8gQJxdyA
Message-ID: <CAGsJ_4yz==eroo6ioGnPDNW2n8Fabg8xW1QBBb=7WNOTHO6ENg@mail.gmail.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
To: tarunsahu@google.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org, 
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 6:58=E2=80=AFAM <tarunsahu@google.com> wrote:

[...]

>
> Questions for Discussion
> ------------------------
>
> 1. Are others seeing this in production or testing (either with small/
>    moderate CMA like 10% / 64 GiB or large CMA like 90% of RAM)?

I recall discussing this issue quite often a few years ago on Android
systems, where physically contiguous DMA-BUF allocations were backed
by CMA.

However, I haven't received any such reports in the past two years,
probably because more and more devices now have SMMU/IOMMU support,
reducing the need for large CMA reservations.

Thanks,
Barry

