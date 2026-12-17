Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1797B606A323
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 19:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zJmPaeZt;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iFWnEeUg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rrdv0MiEuDxkCIXQ/BM4NNTtRctGx2OI5gVZ06V75gY=; b=zJmPaeZt1N4inRSa+luXObJp2F
	MMgfm2YlkJK3210kwatqQkfOzRGSiat6UHi1s1TE7rSWSp0BWrCgHe/DuI3NLAKMrs9SlWWTJFXtZ
	3YfteX+FvyhVVfVi3oof9iIVjiFcRqL6L1rINfBCHxRwT4Ad8MbrrZlTYSbWxUY4rrT1AWtQHt93j
	/Cz7hINJJFLXe30306oExj+mjHISbx8mENy4OfNlPhTIgAoE8FL6qFfeC4JnxTBtLFVv1f7a13VAk
	F+d0lYVlkpBOClCM6VLZkSEZ1/mkNGlfSe8y+SnO24Du6NBOaq8IvpAA1V6lX5WhGSxJ32w3sYZyG
	ZKhPahFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGkv-00000000DOq-4AHL;
	Thu, 17 Dec 2026 19:03:10 +0000
Received: from mail-ed1-x548.google.com ([2a00:1450:4864:20::548])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGkq-00000000DOK-3HP6
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 19:03:06 +0000
Received: by mail-ed1-x548.google.com with SMTP id 4fb4d7f45d1cf-6c6292f54ecso961378a12.2
        for <kexec@lists.infradead.org>; Thu, 17 Dec 2026 11:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534182; x=1798138982; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rrdv0MiEuDxkCIXQ/BM4NNTtRctGx2OI5gVZ06V75gY=;
        b=iFWnEeUguSP8dOGpteG58ingj8P0u8HDnDMbBrzJtEz0fl8JWHCAHWUjZ6oMZ1EFox
         pNklikckUMLkvXekzPU0p8jE2fueQtqf8ASF5HX6YxddyjxPz3ASAuB/wOMHgZVifuqN
         KaTw87+WUKBWdTWEMbfmDl7s1HE4xghjX0rFK6jk7fkcOU7Rr/qhExf8QWbztgWS8qPX
         7s5tpO8BkRfOh0ZT35zFWdJcGS5rPygYzRQJ5x6wUjF4amzmOCo/B71S77PpNKkO3PDv
         G4SH8FwV10tElTbLVF3Aq8Ik63HuljAo9Tb8ODVaMOp8JySAzGTtcnBXfOfWLKUx8u/s
         T6Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534182; x=1798138982;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rrdv0MiEuDxkCIXQ/BM4NNTtRctGx2OI5gVZ06V75gY=;
        b=TqViRVJBAMaBdnhmlSTXm4/1a6DUmiYKgPh0C7D52WMBiLKsNpQxoGhWzo7g2Lrc7x
         CYRJfne+XskX66L/KOktDAk1szd6uX/xfU4kXkSD1cKNuygF/T9VwwLIJfbE422Wv07b
         VF65URFjAOLOTzHfWZCMTN8ZO3uWhjujDTm0jmf18fTWLVgx/PsYp66bJk4eJOVtEvnT
         HW25ATIE33puuvOZ2p1b3cU6cY9HiDPT8dkl6DgthU+Af1fg+415ZUkweggGOB4tqVFg
         Ial4+3iy4kKeZNozxmaGI74WyR0Q/C8GGfIX8YAZbwLntcQbqMIpn4T4Ys5gP//1zbHe
         cB7g==
X-Forwarded-Encrypted: i=1; AL+hErEA9IX2T8NZEl+4V4oS6Wqd3RM8oxzGzRbagpr1LHUeakodDAb/ZjMbKMppV00WzeycE80d9Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uGHVrdlMv1LnWc8IYWt/Rr9QuC6ve/6pKwNd1sb2ZfsdMS9us2n
	Gyme7f0NHZNYMX2O+XllW6N6RCh0g3sOtZvyPFo6vwytmjYF6tH4jykWye9ZbXsaHgRFZqhW0PY
	sDeK96ILEqo8hCXWf8g==
X-Received: from edfg4-n2.prod.google.com ([2002:a05:6402:a244:20b0:6cc:60a1:19f6])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:2747:b0:6c6:292f:53d2 with SMTP id 4fb4d7f45d1cf-6cb35f2aa4fmr1752137a12.26.1797534181973;
 Thu, 17 Dec 2026 11:03:01 -0800 (PST)
Date: Thu, 17 Dec 2026 19:03:01 +0000
In-Reply-To: <CAJBmuSizR_UREyFTY-rcRpA0D2Wj7LaCXZTJD3hmdcCJkGjP3Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <66478b7e-d265-4842-b20e-76985341fb56@kernel.org>
 <CAJBmuSizR_UREyFTY-rcRpA0D2Wj7LaCXZTJD3hmdcCJkGjP3Q@mail.gmail.com>
Message-ID: <9huzecbfu3ve.fsf@tarunix.c.googlers.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
From: tarunsahu@google.com
To: Jin Jo <jinjooo0321@gmail.com>, david@kernel.org
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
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
X-CRM114-CacheID: sfid-20261217_110304_837857_915FB620 
X-CRM114-Status: GOOD (  25.20  )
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

Jin Jo <jinjooo0321@gmail.com> writes:

> Hi David,
>
>
>> BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
>> movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
>> unmovable memory?
>>
>> Or is this really only a CMA problem?
>
> This does not appear to be specific to CMA.
>
> A similar issue was reproduced on an unmodified v7.4-rc7
> kernel with CMA disabled (x86-64 QEMU, 3 GiB RAM, one NUMA
> node, movablecore=1G, no swap and THP disabled).
>
> After anonymous allocations fell back to ZONE_NORMAL, the
> initial allocations in ZONE_MOVABLE were released. Memory
> pressure was then induced through page table allocations.

Sorry for the late replies. I am on leave and only checking mail
occasionally in my spare time.

Thanks Jin for reproducing the ZONE_MOVABLE case.
Here is my $2 cents on this:

OOM case is indeed the same underlying problem for both
ZONE_MOVABLE and MIGRATE_CMA, just reached in slightly different ways:

Movable allocations always try ZONE_MOVABLE first and only spill into
ZONE_NORMAL once ZONE_MOVABLE is full. Once ZONE_MOVABLE is freed
or when a user (perhaps via automated memory manager which observes
low-memory counters) hot-plugs new memory into ZONE_MOVABLE on a
running system expecting to increase the system memory. But movable
pages that already reside in ZONE_NORMAL stay there because there is
no path to migrate them to ZONE_MOVABLE. So subsequent unmovable
allocations can still hit OOM even with plenty of free
ZONE_MOVABLE. New movable allocation will land in FREE ZONE_MOVABLE
so Pressure on CMA will be released for MOVABLE allocation.

With MIGRATE_CMA, Having ZONE_MOVABLE, the OOM problem is completely
due to above issue. CMA must be last resort for movable page
migration. But if there is no ZONE_MOVABLE (mostly case) available
or it is full, then we must rely on CMA for migration.

>
> All three runs hit OOM during an order-0 page table allocation.
> The last complete samples before OOM showed:
>
>  - ZONE_NORMAL free:               2-3 MiB
>  - ZONE_MOVABLE free:          953-966 MiB
>  - Tracked anon in ZONE_NORMAL:  ~500 MiB
>
> No migration of the tracked anonymous pages to ZONE_MOVABLE
> was observed via /proc/self/pagemap.
>
> Georgi recently proposed an RFC [1] addressing a similar zone
> imbalance after memory hotplug. The above reproduces a similar
> imbalance without memory hotplug.
>
> [1] https://lore.kernel.org/linux-mm/20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com/
>
I agree to David, This is Core MM migration issue should not depend on
something (like DAMON) which is default N and not everybody uses it.

~Tarun

> Thanks,
> Jin Jo
>
>
>
> On Mon, 07 Dec 2026 10:36:42 +0100, "David Hildenbrand (Arm)"
> <david@kernel.org> wrote:
>> On 12/3/26 18:58, tarunsahu@google.com wrote:
>> >
>> > Hi all,
>>
>> Hi,
>>
>> >
>> > I would like to start a discussion on whether migration of movable
>> > memory to CMA area support is useful for others or not.
>>
>> BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
>> movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
>> unmovable memory?
>>
>> Or is this really only a CMA problem?
>>
>> --
>> Cheers,
>>
>> David

