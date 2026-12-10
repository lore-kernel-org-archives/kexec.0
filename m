Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA542606A32D
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 10:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GAULg5/v;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=VEz3Kicp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=; b=GAULg5/vypSqVD
	tcC2drSKwvIbdqgkFfo6aTsyhBruIdKDhONOWiQX4we41rzeuaUPdKlZ3InFDoCTKsBlWhpSWQW4m
	1KhoxXwGxAx1VlhS7DWD6GeUuD41yp1ZFxOb6HOVMlD+uWlIm+vjV+gZtyi/HVSQj4roiqBuppsKE
	m51Knq82umzLddfVuSIZiQnCjs4zD2YEsCjH/6s/q0091kAWpq4vk+SjYNtQJ+zd/9CIag6DDc55G
	495PpOFJ7nJQs2nazJnsf/1DvYSx2zqiqYYNmCaD+zzf2XlGIsxK+1VUbB2DM/VoIM+e+3yTDF4sa
	qnqaK2en6yxL4VqvJRAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbPQ-0000000EYse-1JM8;
	Thu, 10 Dec 2026 10:29:56 +0000
Received: from mail-vs1-xe2a.google.com ([2607:f8b0:4864:20::e2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbPN-0000000EYrp-1MNC
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 10:29:54 +0000
Received: by mail-vs1-xe2a.google.com with SMTP id ada2fe7eead31-7d2d18f1bf5so318104137.0
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 02:29:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796898591; cv=none;
        d=google.com; s=arc-20260327;
        b=D71VwPh/mnrDoyf9wUfl6ZRMouq20jdjrghCdCjJ0wCx0mKoiBur1tnvRPzA67G05L
         75vHXSYwusfGxNWBCTubhaLTWSCMngdWt4Pf2UTxgwmfdBDM9iUI1bmvt1zMqOT2cy/f
         IebmEMGMAX8SpEAhEQlft4h2xllH9ek2oKNT/7CFY+ytLjbn4qAxNhqLGEfDc+77Hl6a
         bj9vNwizoKWpRYH1IrRlo0yeMHwz9ODfBmDjCxELxbCHS/4WcpMjxzuWqilgqcLGZ7+9
         +2ivsQQTz7boUApRNVkw92siy/I1IKlNA1F0trTJBejKVgCBsaGWgGJX6yyiuEqYhmey
         f9wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        fh=FkNjf3AEGm8Gd/uqxFpp2+tam3O4mwaGwOnRl3kJcX4=;
        b=TKs1TH8S1RN8ojuGVQx0C4AhvSxgTSYNxSnFkkZ6G0fFs5B+HUGLXgQshPb+TzXyEm
         yicYJLVbbq2RGbdsa3xVioBBMUtXpMnB90oJXvnJA7FN/1cMsuTkglnosJC7xO9tZbCb
         PDfeRDUyftwy+Xwy/ttzlj4eZQwErIRZxE9+ZgMa24D8gsRZKhsvhYCLGP9Ziy3MQz2N
         4q4kN9h9fuPegsIdK92gBb87CY3r+qOYPd4ldLvwMt+9HNsPraKE/zGLDp8ZCPYdf5tf
         xV4HDdGgopwH6AzgoV+6Z/j4/fj/ZBesH4r6NFRdVulzl7j42jDN3XZbuGTJqnKblF7U
         yqFA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796898591; x=1797503391; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        b=VEz3KicpDqhzWNeevtUns4F/Qru8crfWp57mpNldMSct7tleoq8bNUPdXsZuEBSLhB
         u5rlFxPfO5ZeMh+BFhEBeuHoD8HEOSoZFqi3ZG/9aFNkIawsuLwmj5/CxbUjys8keAaw
         bgtrUwXtJMKz4URhxiuffCecuGQkehUUYsPD4eDKbTSYCp50ZWS+nZyUSSx1x+M7r/p+
         3QiPhC9mvRgHQZAAibygM2rxDNJCdyrgpE+4QcRiRqXpk6LXeLTKx9JpPgPE+CrJR5ZI
         nbfCbK4MS1Av5ncn0zhJHhNxjGsASINbpp5DzJzwq7IEWwmHoFaCRr5o/ot47tnvYnvQ
         zrww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898591; x=1797503391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tp4z/FBJL1jBI0bRGjBATp6D4ObAVVDRdJFNaTbqT30=;
        b=OB/WwbphmwK6q+1Lf1uX3nhl+UVfLCUM/OnRUSrlu0/lncVEPOjUoZAcIhFGjDfh4b
         zE1yC/i3sKrI7+KslxOUvfbUVAs3cAdDsXIpoXUTctT+iCkhUUflnwINCEu9suMzYilo
         doQwZp+GecNh81W1rNuksCvId06VQssOwV8l3GCGiQzF6vPgw/uzo97GZ+x8lRpTwuQK
         sFPxDlUm59LX8xBxuF/xP7bPALBSSWEK6inZ1r6wy4BNkbk4RR0BZB3Ql1JXOtJ38E/p
         vtu2UXaBeIiuuAQYQraWKkHnx6zUwziTy/pIeHWefIslYEDiz819MxSqqSM4ob7V89UD
         melA==
X-Forwarded-Encrypted: i=1; AL+hErEu2GsoCQSao+VzMvV3fUVSTVUOsYMfSnqpl3J+0fcR80ETOh0AFwEU9oDNPPfVm5pBE5oFEA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHZsq9AzJvFiTEO+i4VixLrhSLkGA0qKE+erZNKodZyBlHDqCJz
	aR71iE42tUogEb34a63lTlaqqZtwIgOXzL9+Ceb5I0yEQAS9elh4xSR7t+aLbwUCI2rRKC53mBL
	u0hbhHXtcbqJoxKsDCsQWuLLnZPsk4QFxi/XFkAI5Qw==
X-Gm-Gg: AZFdTZepbX6xBdze2qvkS4ghPHikfdFcrw9vtIWXuHDBaiJsUR0B72aZTMAlQzRFiCU
	bc5GbUPWsS1id4NWFCYzWuq2z9u8CI7wG6BrgCV7zlWv9ngQwNUVvP+nrGD/0HEfWxFP2NvykCt
	ks3OQ1Sxt/ahNxQL2PnQIFWnJuF7NTg3geQ+are7WomQk/hFoYb1dO9zdVaw2SQL7Obw6VbtuzZ
	M7WiDbJl9kfH3xM2KnlZl6Gmo3OxJYU0DSNZLgRoHyI18q6FIiSzDYEd0dZ/hW33tDpVlXXh/k4
	4dZasbvFBAdg5G5xoieKIYsMgSFKnxR9XCax24kqoiVvdF0Lob0YX+uefTDoIiLeZGmG206UnMg
	7kLUvwj76kMxn7PiAUgVkjz/7j49N91YYs0162Wu96YJSpliq/N/bBaFF1RPJKCA0y6Pd+2d9fd
	Wiw09DYGfbPw==
X-Received: by 2002:a05:6102:604c:b0:79e:373e:8216 with SMTP id
 ada2fe7eead31-7db488720cdmr2713409137.0.1796898591662; Thu, 10 Dec 2026
 02:29:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
 <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com> <axoQRC56lORtFIO3@chrisdown.name>
In-Reply-To: <axoQRC56lORtFIO3@chrisdown.name>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 12:29:40 +0200
X-Gm-Features: Aa3M54qN3Tstp3qRunNy1hl6Ou61XqeUkKQNvxdJGbYF_NbjylcLgylRjAhf9Zc
Message-ID: <CAF950WKMTpNP7avSL5atBUHw5civm0erp=viMsQCAzRkpXMX0A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] kho: allow disabling KHO at runtime
To: Chris Down <chris@chrisdown.name>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, David Hildenbrand <david@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_022953_399373_DF25E1A0 
X-CRM114-Status: GOOD (  14.79  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 4:36=E2=80=AFAM Chris Down <chris@chrisdown.name> w=
rote:
>
> Hi Avi,
>
> This doesn't apply to the liveupdate tree, since 19640f652acd ("kho: use
> acronym for KHO .c files") renamed kexec_handover.c to kho_core.c there.
> Could you rebase for v3?
>

Rebased.

> Avi Kivity writes:
> >+      for (i =3D 0; i < cnt; i++) {
> >+              unsigned long start =3D PHYS_PFN(kho_bootmem[i].addr);
> >+              unsigned long end =3D start + PHYS_PFN(kho_bootmem[i].siz=
e);
> >+
> >+              release_cma_pageblocks(start, end);
> >+      }
>
> 13bc8f5913b1 ("kho: count bootmem in CmaTotal") in that tree adds bootmem
> to totalcma_pages, so this needs to take it back out.



>
> >+      if (is_kho_boot()) {
> >+              err =3D -EOPNOTSUPP;
> >+              goto out_unlock;
> >+      }
>
> While KHO is on, kho_fill_kimage() gives every kexec_file_load() image
> the KHO FDT, and kexec-tools uses kexec_file_load() by default. So after
> any kexec reboot, this always fails.
>
> d5c7c18635fc ("kho: count bootmem in zoneinfo's cma after a KHO kexec")
> already fixes the zone->cma_pages part. It looks like skipping the chunks
> that intersect a CMA area would cover the rest, no?


Will be in v3.

>
> Thanks,
>
> Chris

