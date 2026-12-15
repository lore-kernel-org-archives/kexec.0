Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8509606A31F
	for <kexec@archiver.kernel.org>; Tue, 15 Dec 2026 15:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XTiAIwnY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ag6KLjnq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fqqTwTqE+FQbtzh7QIGIyj/I7df8Pv7vtPqBAmCC1CA=; b=XTiAIwnYj6qnVW
	rebz6VFz5ww+H6oTIj2GMLuqYKycoKAFhWqY6QHyN2WxuE7ykzPcNL2IMqadNeqmU2DGZfkKRYraZ
	NoBkFRMNg6XRi0tFXpFLeTlXqTp5RCXUV7unipLYnUXft9InHV/mhUxM8Dhzm3am7055LuTn4w0rX
	OCNphKFZDEyHkiHp2orF4LUIe3iFl4Frwi728nQRc+h78rlNh98Zrvr8xESXJrHkZxEHqTo7pqZXD
	dMaCT+tKJY84EjAND1K69/BY4G+uK53czlhTYktoNSawf7CcHFs7sSxcf3oPOE1QkVPBybCgAgza2
	Jd4tJBkSkhwM+a2wzJrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUJ6-0000000B01i-2gAQ;
	Tue, 15 Dec 2026 15:19:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUIz-0000000B01P-3qTh
	for kexec@lists.infradead.org;
	Tue, 15 Dec 2026 15:19:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E7AF43A53;
	Tue, 15 Dec 2026 15:19:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93D421F01569;
	Tue, 15 Dec 2026 15:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347945;
	bh=fqqTwTqE+FQbtzh7QIGIyj/I7df8Pv7vtPqBAmCC1CA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ag6KLjnqGrYHZTU0tQn/s1B9wrkNkmtyqC1V6BS3UFjH6kTvSOhZu6ObGo5kXvBE4
	 /xew71cjPm/rQ1BODT964eQSIuXpDWn8CiER7wOUSY6Xv2TCpEdYRIuaDbxZnMtCVc
	 BqWoJIgNye2dSjYvMgD+CSp8jV50c2swAiTqi1R02RdG8ATaJuttOpbbiQ8nmLeseT
	 Spy56kCVCzsXhtji5YYrPeVAKs74fYLCmhNkEhSLodQM3tS8G4uxyQXoG56jCvNWix
	 23TsJah01uVT4vXH0vEYCa2+3XU8qwYfRB0DzhDurSpWCPtN1cYB0a7jZWmB853NMi
	 8RtDw0vGYwv1A==
From: SJ Park <sj@kernel.org>
To: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	david@kernel.org,
	jgg@ziepe.ca,
	jhubbard@nvidia.com,
	peterx@redhat.com,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	tatashin@kernel.org,
	pratyush@kernel.org,
	linmiaohe@huawei.com,
	nao.horiguchi@gmail.com,
	osalvador@suse.de,
	gourry@gourry.net,
	ziy@nvidia.com,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	hannes@cmpxchg.org,
	surenb@google.com,
	brendan.jackman@linux.dev,
	harry@kernel.org,
	kasong@tencent.com,
	baohua@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-cxl@vger.kernel.org,
	sudaraja@quicinc.com,
	sukadev@quicinc.com,
	pdaly@quicinc.com,
	obabatun@quicinc.com,
	djakov@kernel.org
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within a node
Date: Tue, 15 Dec 2026 07:18:50 -0800
Message-ID: <20261215151851.84985-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Georgi,

On Tue, 15 Dec 2026 03:37:55 -0800 Georgi Djakov <georgi.djakov@oss.qualcomm.com> wrote:

> This series lets a DAMOS migrate_{hot,cold} scheme move pages into a
> specific zone of a node, so that occupancy can be rebalanced between
> sibling zones of the same node under a user-defined policy.
> 
> 
> Motivation
> 
> On single-memory-node systems that use ZONE_MOVABLE for power management
> (e.g. phones and other embedded devices that offline and online memory
> blocks to save power), a hotremove+hotadd cycle leaves the zones of the
> node badly balanced. Offlining migrates the movable pages down into
> ZONE_NORMAL; when the block is later onlined again as ZONE_MOVABLE, the
> movable zone comes back almost empty while ZONE_NORMAL stays full of the
> displaced anonymous pages. Allocation requests that must come from
> ZONE_NORMAL then run into reclaim even though there is plenty of free
> memory one zone over.

Thank you for sharing this interesting motivation.

> 
> Nothing corrects this automatically - the page allocator fills zones in a
> fixed order and kcompactd only compacts within a zone, never across zones.
> 
> This RFC adds a generic "migrate into zone X" capability driven by DAMON
> policy. It does reuse the generic DAMON/DAMOS machinery and adds a new
> capability as the existing node-to-node mechanism cannot express an
> intra-node zone target (e.g move page from ZONE_NORMAL to ZONE_MOVABLE
> of the same node).

I will let MIGRATION developers to comment about the migration side change.

DAMON side change looks good and reasonable to me.

[...]
> TODO:

It would be nice and helpful if you could share measurements of the benefits
that you can get from this change.

> - Document target_zone (ABI + admin-guide), add sysfs selftest

Thank you for calling these out.  I wouldn't mark these as strict blockers.  It
is fine to document ad add tests later, in my opinion.  Especially selftest
could be added later.

> - The vaddr path not wired yet — only paddr migrate supports target_zone;
>   vaddr weighted multi-dest path stays node-only

It is ok to have some DAMON features that not supported on specific operation
set.  We don't ask all operation sets to support all the features.

Hence, if you have no plan to use this feature with vaddr, I wouldn't mind
keeping it unsupported on vaddr.


Thanks,
SJ

[...]

