Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250BA606A325
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 14:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ST1KkSXG;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=D5nQ1FsL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cr0a3FE1KqUbflXv624wlO19MqPgNUsF/+zkZUP9z78=; b=ST1KkSXGeVmz8ifMvoLH9VYpAI
	d9y4fxpas1f7jzbPhu9Mu2RKBF0CUIJ/6NNqhw0Vq+lr+QnGjMK3mfBghdwRKD+uNT63iclmJj+RH
	a69K0ovLkOuEA7H2l3wTD4UrC9Y8JU2/T1dewXJti2aJHjAf+LEbErVl2/1tzCqSxBwrYeNz4tf+S
	G5ZXl6O0VhnnPuaR9RRZiH/UZ2nWuaouIR8aC9UQ0g0b+Xm1jrmYnrYcZA0CXaDTCRhmOWcYJgwy+
	KGT6dmby5aOfkcLCgFjmaIw2KA0f9Gk7tyj3r1UXaL1JZh0TAlAvJ2K9rab98OgobEwOCttk+Zex+
	Vbidh8AQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfXx-0000000Fbrv-3EvT;
	Thu, 10 Dec 2026 14:55:01 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfXv-0000000Fboz-0l04
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 14:55:00 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so11774205e9.1
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 06:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796914496; x=1797519296; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cr0a3FE1KqUbflXv624wlO19MqPgNUsF/+zkZUP9z78=;
        b=D5nQ1FsLZK1qQbLJdhgPM5Q36eVmpLoBTCKlhIxiycr3k6WJLKHkjfOgccNrZmSIt4
         IT7sImWAseZCj9Q50o5U9nX6sDTl/vMIQiADGBCaXQzaD4yuqiKDFbcsg7kIIRGdQmSq
         tpfrkhsgB0z7amxUeZHNC0f8jkJibU1s1JYVmfa6s55FYrvOmz6tO9tYGsWMsLUOlVpd
         eJFJkiFrzjO6xEx6i5JREWokzvBz7wUaBVv+KR1AJXEVM9ujj5Ga7Kpu9CPHnvZZlqEb
         1k6qXW1W05zr2Lysah4nGgkStUBM54VNMMcKec/s3u4OwvqrEee/ymVMj4GJaq4xh4ME
         erRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914496; x=1797519296;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cr0a3FE1KqUbflXv624wlO19MqPgNUsF/+zkZUP9z78=;
        b=qzB93A5dqSbILvYo12S99AgMbDMuPxMTPUfqNAjdeidx5G5W3aYVyBlB/FZz5AJk/k
         wKeAAAr4R2VV1lNosE8vD0QterzQsNTL4Y0VeNYseHDsFCFzxFgTjKzszpJe531wCkWw
         uMepMEhQlq/HTE+gHZsS4aLXEfMsDxYPnIBsf2LLDb8QJKELu8SGE1f8TTzD2zDwin8n
         i/7UYx5fRJri7xxzgnX2OASSrD25WhQiMmkxtN9LLme7MFhMKaQwLEiqEjiZq/tED7mE
         LyeR24Zf5qEZ5Ok6IWNigu4QyAmTXZfufG38vR1BZp3kp4X9SFvwr7PA3yWIvsqU8TnR
         tDog==
X-Forwarded-Encrypted: i=1; AL+hErFRZQP23oZ6rI+4noGo9EH6lOLih/wb9pZR/TATCjjCKEu++7JEy+xP3c26U0e8Ms4hNQWOxQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/I7CrkiTL6316iira0rb+hd18zNy53Dl648y8FaFVRfU7Phzfv
	CUNVUk7VkdpSNMmQiZg3OqcXfjHS6GRVJKoIXBnSMGZtOg49IO+jq7iVKB/6b9mcDfw=
X-Gm-Gg: AZFdTZfc29vOrMABTpv1NCbK4z3DcjiynQD96QwV918EgP0JjTJ9Q8jmxfeAXlq2eFy
	lqz/YmkYZ10uZDR/SHlCCNNeSiHb0WvQ7Vn7m9ZJyPY7YDWIL9fCz6NTiHAxyd3jvOuH1jKy5cl
	VMexJP/l+QmO/wEMruR68TOxmx/WYGiMZzSKy0ObJA5Gio/g9lp+0Pik0ZzXSpHfPC+Oo8qUw74
	hZUFrKNJiMclPNNPvJxITERbSuO93KatLgiO9TlYOnLW6EydOcOzs2s1L9R4RGIOGiaYUzGDm8F
	AMBGx+bnEEveD4cOVJEywClkS0pYvm5AG93xpzNKznYSje46JcuEq7JwKj4CqG97VguD5hleQJW
	7iguHLRGeZBsHx0jFeO3gpNLVSetej3a+jfVhH8Zka6+VDgtcCbjcW4HRGV8yUJ3N3cFFUfDHAW
	0+Fnw1PA/gOkJs6bFfOA57qzVv9jgcyxL9glhWQWUWtOovBCJSQdZX3oBGpCqLRiAMnJueOu1ic
	kftC8QOXwE6oA+3/00LgmEdvBeOTY6IqB6e5ld+pWeRCT/lOMuCSK3zotGZc4Va27C6Ile9I4eS
	4H4WYi5+fEBHNN/AcKAAzSZdUl9l2JCNfsuH+1LmV1s=
X-Received: by 2002:a05:600c:3b89:b0:4bb:e287:f4ca with SMTP id 5b1f17b1804b1-4bc19d9d88cmr50312775e9.19.1796914495791;
        Thu, 10 Dec 2026 06:54:55 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6bedsm14568174f8f.1.2026.12.10.06.54.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:54:55 -0800 (PST)
Date: Thu, 10 Dec 2026 15:54:54 +0100
From: Michal Hocko <mhocko@suse.com>
To: tarunsahu@google.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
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
Message-ID: <axq9PthA3hlN6G3V@tiehlicka>
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
 <axG0Aq0mUmK82OuC@tiehlicka>
 <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9huz1p7uatzr.fsf@tarunix.c.googlers.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065459_271651_FEF9D29A 
X-CRM114-Status: GOOD (  26.64  )
X-Spam-Score: 1.2 (+)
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

On Sun 06-12-26 23:07:20, tarunsahu@google.com wrote:
> Michal Hocko <mhocko@suse.com> writes:
> 
> Hi Michal,
> 
> I have tried responding to your both comments in one big comment below.
> Please take a look.
> 
> > Sorry for cutting your message somehow aggressively but I suspect that
> > with the current CMA semantics there is not really much you can do about
> > your problem. You have reservations and expect you size them to your
> > known users. From that POV you are effectively creating a restricted
> > resource (similar to 32b low/high mem situation). You can (ab)use CMA
> > ranges for movable allocations as an optimization but at the end of the
> > day those need to be migrateable away to preserve the original intention
> > for the CMA.
> >
> > On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
> >> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
> >>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
> >>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
> >>    swap-out makes progress), the zone is declared all_unreclaimable and
> >>    the OOM killer fires despite large free_cma.
> >
> > So what happens when you have your real CMA user to request the reserved
> > CMA and it is occupied by movable allocation that simply cannot be moved
> > because there is no target to move it.
> >
> > In other words isn't this just moving the problem around?
> 
> Not necessarily.
> 
> Ther is a CMA user that does not need CMA till the end of kernel
> life. They use it only just before kernel performs kexec. This is KHO.
> and KHO reserve CMA at the beginning of the boot and this CMA memory
> remains till the end of the kernel life.

OK, this is similar to crashdump kernel cma reservation.

> CMA area currently anyway are used for movable pages. It is just
> allocated based on some conditional rules. What I am proposing is to
> conditionally enable (which will also be configurable) [0] the migration of
> movable pages to CMA area. This will utilize the memory properly and
> avoid unnecessary OOM caused by non-movable pages when certain CMA area
> never going to be used till the end of the kernel lifetime.

So essentially you would like to consider (some) CMAs as a memory tier
and allow demotion to them, right?

Whether that is a viable plan I cannot tell. It seems that kho and kdump
are mostly piggy backing on CMA just because it is an existing mechanims
to have a reusable memory with some constrains. Anyway I would look into
how/whether memory tiering approach could be leveraged for this purpose
first rather than inventing a copletely new approach.
-- 
Michal Hocko
SUSE Labs

