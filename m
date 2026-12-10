Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEF3606A31A
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 02:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UkgESKlR;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vp1RhR2E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=; b=UkgESKlRYxchapfEiQflgstJVx
	wJK6s/gzC+Gsp/TRNLbznnV5rqT0y4ZuZoL76TFVUvMTvrYyp/F0lniACx7zQUTibiCLjoRoBJKtS
	iz+CBpW2KqHIH07+S4FsNfjkNfYMp0URdLW4JOJYnswYpOZVloNKwEKmORN9yCWQdxEuRmXmmXZzp
	l5GPxo/BMMEUL9UuElQVgziAcXqNT/6+/xI92VLsRPKdodwnPtLklu0LfrAa3aESI8a9W0ifPo87w
	IzXrafvSz6JD+Se5+8gZuR0I2FuqB+UbCYkTuNpv2R9YUIN7lo1JjkJmpEBIsMLCKdP2RnTXUpeax
	LdtB6jrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbU1k-0000000Ditb-0D0R;
	Thu, 10 Dec 2026 02:37:00 +0000
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbU1g-0000000DitG-3qBh
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 02:36:58 +0000
Received: by mail-yw1-x1132.google.com with SMTP id 00721157ae682-8b6fc6923f7so22024607b3.3
        for <kexec@lists.infradead.org>; Wed, 09 Dec 2026 18:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796870215; x=1797475015; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
        b=vp1RhR2EmxChJqmZtvyK+5gaKXDEGctFfP2gafS0C0sdRjDJDz/YGLRs4XT+NL1upg
         DAVOO0bmsEVE35hyzotVqVNQmolCGhsgQmUOnW4Yax7+MD6GNO89+jduQ3POWXAd9saB
         RwdN8pHuu8gUmwjSw7SIKnkDDjVHWSe9HqXWY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870215; x=1797475015;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tEzMgrRd3lIxqGd+AlC0P6xbCwydBeUqFUuuybDcViA=;
        b=bZ9abWlxvUpqNHksxfeFwmnqhbUn/byD1cQDUKNrr7t1MLA5vcFvlnszexUl5ibEw4
         Ie+EhppTUUH97x0Qs2HfjpEB0vz9H0w0VV4Wl81g4gA8/sd0NvKdmilRmowpuNEe9GX6
         1Hv7tK/l1D3/uAr2tx2veyYHB1zAbNIn/IKx06jB/28Ceht6iROU5gR71g0oH52mbgwS
         ilVsgyd2uAoXYNRam9RJyF4j7EhRlUIR0bcg4/VdvkUlnBG7ZxSKC3i07s5R1cEeuvkW
         P5tPpxLdeZKhOdj9bHOSCrKCTNPmbmiUUcZTXTCLUXC3w+XiXu7PDHJI+OYxWXEeDemw
         q7Pw==
X-Forwarded-Encrypted: i=1; AL+hErGOfYY2vQ16ePYwS+E+74BcBgD8BFGqeCbiAN+7IW58NI87b7rKerB33tQLdpdncbY+zPHRlQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9h3VRyPTFgWnWiD7J5GeEpyaKkDODvfdokKpVudyPUgFGTgmgr
	BBW3UbyH/naWOcRBJ5oT78yd8k1OK1uBiyVqpEWmmIywUJVvwhobVtgOBdNOfvMzz0Q=
X-Gm-Gg: AZFdTZca5RJBaNqUcqkYwjo98vSyezf+0kFoNFcHYEYLXYsOBzU1EgNKQkdoXWrxO2L
	tI/auBoO+r/TD2wvANeLw0MKVHB5kT6hMo0dMCVWaWnPTq08Fp3UDHNyCeaCEXmjqoX9+rjPgvs
	5qCgUTr1dESXAf+JKY7h79nZtul9qo4DctA87G44+V0iAJ6AHSWo7nmD9gQ10wAaCtv42U/CL7A
	W19lJXP2DHY2aQV5W+UBb8EUALQBCiqwfJM3q1Mp6rhg3kcQnH1c7UeGJb/Gpm1XhfGcGBuS1qt
	QYnDmAxx1oedG+gfySkHH6BbHvG5CMfCkVZNMmOSsND3BoPCcOdCPhnRU3YWtbY9AVtY1k9DH22
	F3i8LBxNBUD/urQo+rqZf7VD+7SQlgwjvtYCyhAvWWaEg+dW+N7o2oz30UulCm++ONHb9QtGWeQ
	3VN+5eNNoAvbI50nFjH6PBpXW3uf0C+hsDNiwuAE7vYpxSlpVR4EkextOUWW7yoTKsS2Yfm3WE5
	Fnji0hum4lDsQxuMKMa8udOJMGOgSUqCXAKN9Gy9aWKi0/LKBjbPmP0skgipq9wIBEpiJP11UKZ
	6nSA9e1N4Cs4ZzsrLFMGcNcUwDG+U8o1nz2VJ6wBdHmkdg3DzD+P5hV2Dyg3pl8rn58dMEsv3AA
	9vDOfO02w7+1sp1k64K62hhG5XUaQBc3AhZLLrhGsyYTIXIF/yeeCGHcZ9oTHWrPa6uFKJTF6rC
	MRtEtDOc0sew1H3n0bryina5VRgJRrq9APp1qWk82HKIIQvlXB6UzSfQkbg6yQE1mFq8lD7l1yc
	DK2r1YVOIIMajJmWZQ=
X-Received: by 2002:a05:690c:92:b0:8b4:f787:a127 with SMTP id 00721157ae682-8b735bacbecmr22805297b3.69.1796870215534;
        Wed, 09 Dec 2026 18:36:55 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ea58asm18644637b3.37.2026.12.09.18.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:36:54 -0800 (PST)
Date: Wed, 09 Dec 2026 21:36:52 -0500
From: Chris Down <chris@chrisdown.name>
To: Avi Kivity <avi@lists.scylladb.com>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org,
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, David Hildenbrand <david@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Avi Kivity <avi@scylladb.com>
Subject: Re: [PATCH v2 2/2] kho: allow disabling KHO at runtime
In-Reply-To: <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
 <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
Message-ID: <axoQRC56lORtFIO3@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_183656_967035_2D5101C7 
X-CRM114-Status: GOOD (  10.07  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Avi,

This doesn't apply to the liveupdate tree, since 19640f652acd ("kho: use
acronym for KHO .c files") renamed kexec_handover.c to kho_core.c there.
Could you rebase for v3?

Avi Kivity writes:
>+	for (i = 0; i < cnt; i++) {
>+		unsigned long start = PHYS_PFN(kho_bootmem[i].addr);
>+		unsigned long end = start + PHYS_PFN(kho_bootmem[i].size);
>+
>+		release_cma_pageblocks(start, end);
>+	}

13bc8f5913b1 ("kho: count bootmem in CmaTotal") in that tree adds bootmem
to totalcma_pages, so this needs to take it back out.

>+	if (is_kho_boot()) {
>+		err = -EOPNOTSUPP;
>+		goto out_unlock;
>+	}

While KHO is on, kho_fill_kimage() gives every kexec_file_load() image
the KHO FDT, and kexec-tools uses kexec_file_load() by default. So after
any kexec reboot, this always fails.

d5c7c18635fc ("kho: count bootmem in zoneinfo's cma after a KHO kexec")
already fixes the zone->cma_pages part. It looks like skipping the chunks
that intersect a CMA area would cover the rest, no?

Thanks,

Chris

