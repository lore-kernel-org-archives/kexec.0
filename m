Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE80606A33B
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 15:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lL9BD3wB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCkmKLiA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e9itwD6HhdJzbI52ljONJTfeNxV0YGY2CWdYKH+tdR4=; b=lL9BD3wBVduIeVMV/6H8FN06qS
	d8D3D6cPc0HPxRVkuFtcIxccl2ICwBEis7p8QloW/HFSEbG4wW+N4F0n1xeNOPF/Tf8m6/tagc3yY
	x9h6W75amLlCnDzynCQOxKmYfg7BR4Tw4fLBNFcl1Sjfha0xnpDfqbe3218nTOLMustac8ChUx3lB
	xxTCy71/Oey2emlVgrDBjbT1ZBsF8DgpG2nAVePjQEnZ63oPJSBCqx9Nl5bcXyTabQ/msDlvU9QvF
	97QLX7uqjdJPBOxO5aXddxpjyV4N1Wpqdhf5ai57Ory/wm+Z7G7rLs58iv6qnUfbgVMDf9FgEq3I3
	PZ/VhnNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgTs-0000000FqJn-0QWq;
	Thu, 10 Dec 2026 15:54:52 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgTq-0000000FqJQ-3t0U
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 15:54:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A67E62F81;
	Thu, 10 Dec 2026 15:54:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57ED11F0092B;
	Thu, 10 Dec 2026 15:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918089;
	bh=e9itwD6HhdJzbI52ljONJTfeNxV0YGY2CWdYKH+tdR4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YCkmKLiAKHtwwQoUWEgkQK/W9/18lXw0sZPJ8GnR1z+It87TuHNyiiRbEa2Ij10xA
	 qQEVcP5lAm93n/MxR62cOMN7Q1GuoZJt0wlsQvjePjhC22lftBuIWyDdp3sGPZIKBH
	 Vmf+7FQcJoS63F/xCiNVHFgzNG+YG2NQ+U4Q+GiiRO6E/tCZ39KVaid/8mSpfMSNnI
	 JAfrzSUhGIvr1Qg/jxhb2PpwjoUuoZkpzKvV+Wnbdh/FHfRpJzE5DPLLhmOfzYfTOZ
	 JqYppyfiwPNZJC4Vhmoo6m8Sdl6QDQ3NjoSnceZTUAFaWR5/YV516b3cBCUaRFCd3h
	 o/YXRFomAdWgg==
Date: Thu, 10 Dec 2026 17:54:35 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: tarunsahu@google.com, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com,
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org,
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	David Rientjes <rientjes@google.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Wei Xu <weixugc@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Baoquan He <baoquan.he@linux.dev>,
	kexec@lists.infradead.org
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA
 (no non-CMA -> CMA migration)
Message-ID: <axrLO5LMv8ayfgR5@kernel.org>
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
 <axG0Aq0mUmK82OuC@tiehlicka>
 <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
 <axq9PthA3hlN6G3V@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axq9PthA3hlN6G3V@tiehlicka>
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

On Thu, Dec 10, 2026 at 03:54:54PM +0100, Michal Hocko wrote:
> On Sun 06-12-26 23:07:20, tarunsahu@google.com wrote:
> > Michal Hocko <mhocko@suse.com> writes:
> > 
> > Hi Michal,
> > 
> > I have tried responding to your both comments in one big comment below.
> > Please take a look.
> > 
> > > Sorry for cutting your message somehow aggressively but I suspect that
> > > with the current CMA semantics there is not really much you can do about
> > > your problem. You have reservations and expect you size them to your
> > > known users. From that POV you are effectively creating a restricted
> > > resource (similar to 32b low/high mem situation). You can (ab)use CMA
> > > ranges for movable allocations as an optimization but at the end of the
> > > day those need to be migrateable away to preserve the original intention
> > > for the CMA.
> > >
> > > On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
> > >> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
> > >>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
> > >>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
> > >>    swap-out makes progress), the zone is declared all_unreclaimable and
> > >>    the OOM killer fires despite large free_cma.
> > >
> > > So what happens when you have your real CMA user to request the reserved
> > > CMA and it is occupied by movable allocation that simply cannot be moved
> > > because there is no target to move it.
> > >
> > > In other words isn't this just moving the problem around?
> > 
> > Not necessarily.
> > 
> > Ther is a CMA user that does not need CMA till the end of kernel
> > life. They use it only just before kernel performs kexec. This is KHO.
> > and KHO reserve CMA at the beginning of the boot and this CMA memory
> > remains till the end of the kernel life.
> 
> OK, this is similar to crashdump kernel cma reservation.
> 
> > CMA area currently anyway are used for movable pages. It is just
> > allocated based on some conditional rules. What I am proposing is to
> > conditionally enable (which will also be configurable) [0] the migration of
> > movable pages to CMA area. This will utilize the memory properly and
> > avoid unnecessary OOM caused by non-movable pages when certain CMA area
> > never going to be used till the end of the kernel lifetime.
> 
> So essentially you would like to consider (some) CMAs as a memory tier
> and allow demotion to them, right?
> 
> Whether that is a viable plan I cannot tell. It seems that kho and kdump
> are mostly piggy backing on CMA just because it is an existing mechanims
> to have a reusable memory with some constrains.

Well, yeah :)

In older kernels kdump just reserved a chunk of memory at boot and that was
completely unusable in runtime.

With CMA, the memory that kdump/kho will use during kexec has usage
constraints but it's still available during runtime. 

> Anyway I would look into
> how/whether memory tiering approach could be leveraged for this purpose
> first rather than inventing a copletely new approach.
> -- 
> Michal Hocko
> SUSE Labs

-- 
Sincerely yours,
Mike.

