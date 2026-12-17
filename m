Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDDB60A2605
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 17:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gTDPyHvf;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CG5savjp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IGSXX25AUuOOEXYYAcfS/3yP/OKDUQpr2c29y8W0OKI=; b=gTDPyHvfBVv2VhhI/aHLnjtI+D
	hauWrwMexl9SMjSZnN6nIVi4Lw7bQ6nJDNtaCsCn5hYL/IATgLkLNOPj8YKidqhgZ2hSf5sMdGzIC
	KfceQ8z4NnIIWROytEGK60Rw8GnH3bPLRoJf8rhjjbcUCQwNC//oH3IyPlt39sjoXuRZentJbEx2I
	XVbOmAdVFUwd1SpHv1qd0yOWcpiyIqdsoRjmDQ51RHSFlb8WWothjdLR0hNqATh9Jg4ynxJEWfUc3
	JMSQ4h5aedax5dFSEV2284vCkuW3mH1YDDndg3zASPMRvBZnwJE5wOh7qXqt7UB6s5INxYBy+i1bc
	c7a9mjLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF1H-0000000HVyZ-1lFn;
	Thu, 17 Dec 2026 17:11:55 +0000
Received: from mail-ed1-x546.google.com ([2a00:1450:4864:20::546])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeF1E-0000000HVxE-1Qib
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 17:11:54 +0000
Received: by mail-ed1-x546.google.com with SMTP id 4fb4d7f45d1cf-6c368d49aebso989885a12.1
        for <kexec@lists.infradead.org>; Thu, 17 Dec 2026 09:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527509; x=1798132309; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IGSXX25AUuOOEXYYAcfS/3yP/OKDUQpr2c29y8W0OKI=;
        b=CG5savjpTwuXJJ4S7bAVn8+x0ncmbXNeFRIDpQJiiq/glKXVkju+iidrjBopH0tB33
         NHZQmSD9aU2ucVFz479KRvOxtIyrbCMlMdMiNrKnKRb6GjA2k36DbyGAew04a9ARNEqc
         deWaOtCglv9l4zXpe9UejqRUHb9T4mQYK/M8oestmurJ1Ka++4Y8NguJEP9qWTA92rpp
         vaP/4qkWyhWSQZLyRIYOOx34zbda+mUt1wIRM7gdP89omZrjv0OggEuTV7xKeRtzELo6
         I9Ao6Qo5HoR62pef+NGeSn+hOStmPnb6anWNYwOSct3p7oNX7ZuoQJZ6EUvc+3VTSs8L
         M1Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527509; x=1798132309;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IGSXX25AUuOOEXYYAcfS/3yP/OKDUQpr2c29y8W0OKI=;
        b=r9pJWJtApn/z3QcMGMWzdtuw/JwWc2iRIsaPIcOXglMXQdjy/M1WzXj4ulH0zqKFJY
         WOXkIam9Xoagbn0BVgBjChfEL+mCZlRizzjxxBrC5GC3JCsycVp4Gd/6qBJ5hM65WaZK
         oiJPvJJwg/Hb9PbHgDSDikmwh25NNju5uhGrgpp55KsgGJJlOO/ZP7sGpgUTlMhN7S4V
         LIon2axeatNaQMR6PanS80shj8eP/1+JWj/e5os8smnW8q4QmjV7dsK8ccPJ+ZMmSz0E
         Vyri7LXd+3hnfKVWMTbbI7ShEi93PVt027GlcmIVyj0vwDW4NNhKeZZE+9lkik+MGfpf
         6vKA==
X-Forwarded-Encrypted: i=1; AL+hErE61WPggpQVA9wNjgs4P9Hx0EC7pPVgQeEE2cmxM6Y8C11b76wC5JmQuyOO9Zw5/M2u3BJ4hw==@lists.infradead.org
X-Gm-Message-State: AB4q+uH2TmAEEqxlcm45QM1Luc8QRQSVFDYTuAcgWNLaNWGMyj9c337K
	4CHydo4k5fKmSVHgxb+34aQ5EQ7h3nEOOaWQccfL6FWMjrIan8A4Fp8i6M+XM5bEnz9dAz5S2T/
	FW7Av8dJc0FMHbkw/Og==
X-Received: from edr16.prod.google.com ([2002:a05:6402:44d0:b0:6b5:79ed:5cc7])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:2709:b0:6c8:385b:ce6e with SMTP id 4fb4d7f45d1cf-6cb31de2890mr1450354a12.4.1797527509372;
 Thu, 17 Dec 2026 09:11:49 -0800 (PST)
Date: Thu, 17 Dec 2026 17:11:48 +0000
In-Reply-To: <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <axG0Aq0mUmK82OuC@tiehlicka>
 <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
Message-ID: <9huzh5gbu90r.fsf@tarunix.c.googlers.com>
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
X-CRM114-CacheID: sfid-20261217_091152_406167_BDA7A434 
X-CRM114-Status: GOOD (  35.39  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tarun Sahu <tarunsahu@google.com> writes:

> Michal Hocko <mhocko@suse.com> writes:
>
> Hi Michal,
>
> I have tried responding to your both comments in one big comment below.
> Please take a look.
>
>> Sorry for cutting your message somehow aggressively but I suspect that
>> with the current CMA semantics there is not really much you can do about
>> your problem. You have reservations and expect you size them to your
>> known users. From that POV you are effectively creating a restricted
>> resource (similar to 32b low/high mem situation). You can (ab)use CMA
>> ranges for movable allocations as an optimization but at the end of the
>> day those need to be migrateable away to preserve the original intention
>> for the CMA.
>>
>> On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
>>> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
>>>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
>>>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
>>>    swap-out makes progress), the zone is declared all_unreclaimable and
>>>    the OOM killer fires despite large free_cma.
>>
>> So what happens when you have your real CMA user to request the reserved
>> CMA and it is occupied by movable allocation that simply cannot be moved
>> because there is no target to move it.
>>
>> In other words isn't this just moving the problem around?
>
> Not necessarily.
>
> Ther is a CMA user that does not need CMA till the end of kernel
> life. They use it only just before kernel performs kexec. This is KHO.
> and KHO reserve CMA at the beginning of the boot and this CMA memory
> remains till the end of the kernel life.
>
> CMA area currently anyway are used for movable pages. It is just
> allocated based on some conditional rules. What I am proposing is to
> conditionally enable (which will also be configurable) [0] the migration of
> movable pages to CMA area. This will utilize the memory properly and
> avoid unnecessary OOM caused by non-movable pages when certain CMA area
> never going to be used till the end of the kernel lifetime.
>
> Incase KHO will need CMA just before kexec and can not find the memory
> in normal zone to move movable pages out of CMA, there are two cases
> that will lead to this and should be acceptable which IMHO are better
> than OOM:
> 1. Before kexec user perform preservation calls to preserve files, and
> these calls first pin the memory of these files, So pinning anyway
> trigger migration of any file's movable pages in CMA out of CMA, which
> might cause reclaim but not OOM [1], and preservation will fail if
> migration is not sucessful, then user can make decision on killing
> certain process to free memory that user find ok instead of kernel
> deciding to kill random process. And again retry preservation.
>
> 2. Just before kexec, KHO will try to free CMA area which it has
> reserved so it will again trigger the migration and this migration will
> trigger the reclaim but not OOM [1], So liveupdate will fail and user
> can again make the decision to free memory promptly instead of depedning
> on kernel by triggering the OOM on random processes.
>

2nd option is not correct, KHO does not try to free KHO_BOOTMEM CMA area
before kexec and does not care about the memory staying in KHO_BOOTMEM
(reserved CMA) area because system already has preserved and pinned
the needed memory. Rest is going to be thrown away anyway on kexec.
Sorry for missing this.

I am just correcting my above statement, But it does not affect reason
mentioned in this reply.

~Tarun

>
>
> [0] I am not yet sure what confugration we can add to control the
> migration, but I meant to not trigger migration everytime to occupy all
> available CMA instead limit the migration to certain size of CMA and
> this size can be configured based by each CMA user what they want, Like
> KHO can hint the migration to use its full size, but hugetlb_cma can not
> accept this so only 10-20% of its size.
> PS: I am yet to go through Frank's RFC to find his design.
>
> [1] Currently, it triggers OOM and I have patch that avoid it by passing
> a GFP flags, MAYFAIL. I respectfully invite KHO folks to discuss
> this if this change sounds good.

Posted the patch:
https://lore.kernel.org/all/20261210074617.442306-1-tarunsahu@google.com/

~Tarun

>
> ~Tarun
>
>> -- 
>> Michal Hocko
>> SUSE Labs

