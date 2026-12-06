Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40057606A31F
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 23:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YRKUKLIP;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a0AHklar
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JbIW6bMQ6/O2D7nMnvEAZTrBx604GGnUvurrklm0Ef0=; b=YRKUKLIPzl0Jr42q1CAcT3pqPw
	/Agmoq5d62e3SWZo0rkigD9mcg+mM+H3pIR2n/kkS6y3T20DEqrx6DrV3XBhkHFTvUuiVeLnBUbrR
	MSyut4EitQddcdi587qFqrz1AK+0jRlkYadczWMnJxZ/ohLyU7aKYsONnJzt4M7pyIeL4lLoKCUrT
	HRvv2pAsSpXrxul3zeBsyLNIf/2Rb6B3X4fRobpkpwRXrWwJtxXEhXOfRJcDzkDIGiSV+IAkZY51J
	2yNhpdaAIBxeBMQ85GCaXIgcB6kG/34Xb9Kg2c2Y+YNSHLDmxjSdhH9AybOEGUIEqv8JeBY9qtgPr
	z0QESWGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLKL-00000004EPJ-2oqB;
	Sun, 06 Dec 2026 23:07:29 +0000
Received: from mail-ej1-x646.google.com ([2a00:1450:4864:20::646])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLKI-00000004EOv-1dsK
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 23:07:28 +0000
Received: by mail-ej1-x646.google.com with SMTP id a640c23a62f3a-c54a3ed0115so90457666b.0
        for <kexec@lists.infradead.org>; Sun, 06 Dec 2026 15:07:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796598442; x=1797203242; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbIW6bMQ6/O2D7nMnvEAZTrBx604GGnUvurrklm0Ef0=;
        b=a0AHklarj+D2Cc4L8JwIzuPirnlatR0Kgm9Y+FjBMJIMW+iGGhInjPjh3mUMNTWpGK
         cwndeXQcYrYAKF76PRxLocEhlEjC8xB80fYZ2qDmiZy4WXUWQbsIFyELw0ndAHcUajRZ
         JvkzA1wqM8rUFTdrxe6xz6TKaGJqXnC3L8HR7TSMaxDXrM7BlCl8QRuZFDJzxsJHvIhF
         pravYZYhRVPnn6NrUqXPQGkZJHrfIEQ4Jo5UzhHEfMWTSA+B4QWkRbAJzWAQoyRNz4mA
         UyCUq4LzaIliNcpfHmjJ5Xe+r0K6VCrGkP8UL1pJMVIi+hcrjDLE9Kwn0VH7sa7UycZd
         TNOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598442; x=1797203242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JbIW6bMQ6/O2D7nMnvEAZTrBx604GGnUvurrklm0Ef0=;
        b=EE4XRclvMKvRZMLrY7AbbMILMpg7G1HmyXAIOm1JG+VveWn5Jzs0yQ9TjkqpwJacR2
         P0kSKJkrTGkwww5yR2zi6l1247v1+J7kTJZSmWZJyqC2Q39NVFQ45PeG9ETbIXbhgaxh
         tmM3CXBAiVd04K3PIrSfJiCwrSnZoh2TWHBcSelQhUQ2uSavvqQTozMXYGBZhUO+5PcB
         wIkxmtjH6iX6Cn9VNFl9+vhRkoulHrNPtkZCRctTsokWGPhgxRAN0wk1k0QunRf74ov4
         38HAhepMtox3C2IZQDxEKqI+/+0qkIBrBAs07ouqVEQbryy9x28mYjWkk/0D0Su1jTd3
         im2w==
X-Forwarded-Encrypted: i=1; AL+hErGR+Azc56YjoXylYW7nTAoe4NJyQ8oTMHveoby/D1vanr/4ZY+bbZ4Bkkp3WHhKWQX+7aXi9w==@lists.infradead.org
X-Gm-Message-State: APuU4Z8h7O74rDWmbynVlV1NATV3U6S4eZz9gpiKoJ+IeMdrZWiURjoC
	ufR30JpwQj80+mgm652y9R5kNqKtf7+9jp2rQ2jzg+qdUCBMHnc68mHiarwKc7P6BSPFeWqZpOx
	sJ8G6wTlvnb60aEOKSQ==
X-Received: from ejek21.prod.google.com ([2002:a17:906:2a55:b0:c3f:70da:329a])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:c8c8:b0:c29:4fcb:2886 with SMTP id a640c23a62f3a-c52624ad4cbmr511123366b.39.1796598441317;
 Sun, 06 Dec 2026 15:07:21 -0800 (PST)
Date: Sun, 06 Dec 2026 23:07:20 +0000
In-Reply-To: <axG0Aq0mUmK82OuC@tiehlicka>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <axG0Aq0mUmK82OuC@tiehlicka>
Message-ID: <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
From: tarunsahu@google.com
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com, 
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
X-CRM114-CacheID: sfid-20261206_150726_722968_0D14BF3C 
X-CRM114-Status: GOOD (  24.86  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Michal Hocko <mhocko@suse.com> writes:

Hi Michal,

I have tried responding to your both comments in one big comment below.
Please take a look.

> Sorry for cutting your message somehow aggressively but I suspect that
> with the current CMA semantics there is not really much you can do about
> your problem. You have reservations and expect you size them to your
> known users. From that POV you are effectively creating a restricted
> resource (similar to 32b low/high mem situation). You can (ab)use CMA
> ranges for movable allocations as an optimization but at the end of the
> day those need to be migrateable away to preserve the original intention
> for the CMA.
>
> On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
>> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
>>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
>>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
>>    swap-out makes progress), the zone is declared all_unreclaimable and
>>    the OOM killer fires despite large free_cma.
>
> So what happens when you have your real CMA user to request the reserved
> CMA and it is occupied by movable allocation that simply cannot be moved
> because there is no target to move it.
>
> In other words isn't this just moving the problem around?

Not necessarily.

Ther is a CMA user that does not need CMA till the end of kernel
life. They use it only just before kernel performs kexec. This is KHO.
and KHO reserve CMA at the beginning of the boot and this CMA memory
remains till the end of the kernel life.

CMA area currently anyway are used for movable pages. It is just
allocated based on some conditional rules. What I am proposing is to
conditionally enable (which will also be configurable) [0] the migration of
movable pages to CMA area. This will utilize the memory properly and
avoid unnecessary OOM caused by non-movable pages when certain CMA area
never going to be used till the end of the kernel lifetime.

Incase KHO will need CMA just before kexec and can not find the memory
in normal zone to move movable pages out of CMA, there are two cases
that will lead to this and should be acceptable which IMHO are better
than OOM:
1. Before kexec user perform preservation calls to preserve files, and
these calls first pin the memory of these files, So pinning anyway
trigger migration of any file's movable pages in CMA out of CMA, which
might cause reclaim but not OOM [1], and preservation will fail if
migration is not sucessful, then user can make decision on killing
certain process to free memory that user find ok instead of kernel
deciding to kill random process. And again retry preservation.

2. Just before kexec, KHO will try to free CMA area which it has
reserved so it will again trigger the migration and this migration will
trigger the reclaim but not OOM [1], So liveupdate will fail and user
can again make the decision to free memory promptly instead of depedning
on kernel by triggering the OOM on random processes.



[0] I am not yet sure what confugration we can add to control the
migration, but I meant to not trigger migration everytime to occupy all
available CMA instead limit the migration to certain size of CMA and
this size can be configured based by each CMA user what they want, Like
KHO can hint the migration to use its full size, but hugetlb_cma can not
accept this so only 10-20% of its size.
PS: I am yet to go through Frank's RFC to find his design.

[1] Currently, it triggers OOM and I have patch that avoid it by passing
a GFP flags, MAYFAIL. I respectfully invite KHO folks to discuss
this if this change sounds good.

~Tarun

> -- 
> Michal Hocko
> SUSE Labs

