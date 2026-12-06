Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CD1606A322
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 23:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3VFH63Nj;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VOIjDwne
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=exSOu/OGoIxG6TwgpQE7t8/gMyH73t135tc+DSQwSbI=; b=3VFH63Nj7hCQPmIZ43PqXhaqfe
	Avftr47JBBPbo2cstp9Dvx6ddHJuP4JbXW1uXiWLqrk+0AnUCVboxqGvtTU7mWCo6x46cddARkXKr
	pp6zqTZXMS6tE/Y+oTHifpNcJ0TPj6jtHeazCmtdsW7aN8BUS1ds8Iyk7AuMo6bCkrJ1rXA17uyCh
	O5rR53xu7uoiERMgpeo0oCOaKwsSSHiZYTN0Y+NdN+gR+/aBtFsz+Ad3brjIRTJO8i0r8dN4bDv24
	97K8uNI1LlzkllqeTY9JrWfCzOA5YKsId+sDmq17ESEPQK8G06HRtvKafA7HMjhpXxjvqtqSrst2t
	n6Xwb/ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLNf-00000004Eiz-32ci;
	Sun, 06 Dec 2026 23:10:55 +0000
Received: from mail-wm1-x348.google.com ([2a00:1450:4864:20::348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLNW-00000004Ehk-3rvq
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 23:10:54 +0000
Received: by mail-wm1-x348.google.com with SMTP id 5b1f17b1804b1-4bb68d624baso24068765e9.2
        for <kexec@lists.infradead.org>; Sun, 06 Dec 2026 15:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796598642; x=1797203442; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=exSOu/OGoIxG6TwgpQE7t8/gMyH73t135tc+DSQwSbI=;
        b=VOIjDwneUGbEPp0wQ5xWL8BdRuTi+jMPr+ryx1gedcIERgacDLyuv/DdhLSIGOiQiH
         MtbSXyturdLjB5dMHDbeTTi57DrJimImQ18zwRUbutu3H2HB79zjeJpiNlAL2BYy3sHw
         rFkGVIgUW62Lqb+9NNVwlYQJlmzdct3iDTDunpVqPgXF7KShA/4YEwQe1CIlAqGcdbnQ
         Xr3NtAjnM/k2UV2MqplEikPWYLcZk/oUaClFTgaWZTk/4zc5rxPVTf2LZoO+i2tDp4rz
         oeb0/g3HVi/qh6f1SV+Jv3UG/7DRzLPcuSUrGt7b/ykZHba9t/HAUYv70mn+RhbG0OAj
         QoWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598642; x=1797203442;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=exSOu/OGoIxG6TwgpQE7t8/gMyH73t135tc+DSQwSbI=;
        b=lys0DNTWRJ+aQHfRGUqTNWV9TFRG637DWzSfBjgvE9iO4UE60Tmde76ToJ9FXA1ShD
         qvI6P/ioGM0VBIOcdhWN9Xz6ejQXvS/n47QKyvsMiYf1Pblq0hDrYhfuplk0qPHbC1mT
         M77n1jBvN6vR5BNdgXK+GtD118Gop3LiWr6yhDKMi+Hslzat2uaLL+4dDG9mvABfBu8S
         Hj28Mzr0lbiy0pJ0yzxlNO19/alPIApPYutm4JU7siAJmEDtuHaGgzyW3aItU6Yr0mve
         6Flp43WCy3iIA/P5ofqXMc4lihvsyLzla8sqs6PLriLG0AnAS7+3JrtVkvz4CD0TYi67
         pYzg==
X-Forwarded-Encrypted: i=1; AL+hErHqxL/DfQBYSxkt8AkxrU3uqY70TTdGw0HDVlap8vswJo+C78EmoT0zdryDk48pzlc5zabNrg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+rx5VgQXnHm0gvwJdAQ5bGWutf20TVmxYMgj2R9rw4mnrY1/XE
	az134vGSArzQe9WUzAJK/HPp2T6qB9jNpQaNFxOebbHnjeAeK0pqs9iCxdmZOyyGyYK6tyBi583
	yy4XeMG8RxluOE8w8qw==
X-Received: from wmmi24.prod.google.com ([2002:a05:600c:4018:b0:4a1:f37f:7f0b])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1f92:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bbeb850f9cmr182105955e9.10.1796598642131;
 Sun, 06 Dec 2026 15:10:42 -0800 (PST)
Date: Sun, 06 Dec 2026 23:10:41 +0000
In-Reply-To: <CAPTztWao+-mqpXtYBav=OO+6xf3-E7SgNpGar9bxeAsw2_Yo8Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com> <CAPTztWao+-mqpXtYBav=OO+6xf3-E7SgNpGar9bxeAsw2_Yo8Q@mail.gmail.com>
Message-ID: <9huzy0a29f9q.fsf@tarunix.c.googlers.com>
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
From: tarunsahu@google.com
To: Frank van der Linden <fvdl@google.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_151049_234152_C8842A7D 
X-CRM114-Status: GOOD (  15.43  )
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

Frank van der Linden <fvdl@google.com> writes:

> On Thu, Dec 3, 2026 at 9:58=E2=80=AFAM <tarunsahu@google.com> wrote:
>>
>>
>> Hi all,
>>
>> I would like to start a discussion on whether migration of movable
>> memory to CMA area support is useful for others or not.
>> Under high memory pressure, unmovable kernel allocations can trigger
>> OOMs even though the CMA area has plenty of free memory. A C
>> reproducer and a QEMU runner script are included at the bottom (Credit
>> goes to AI).

...Skipped

>>
>
> This is a known issue - I sent an RFC patch last year that aims to fix
> this: https://lkml.org/lkml/2025/9/15/1735
>
Thanks for sharing, I will go through this and respond in sometime.

> My version was aimed to a specific scenario. Rik played around with it
> a bit, making it more generic, but I think things died down a bit
> after that. Or Rik decided to go a different route, my memory isn't
> quite clear. Maybe Rik can chime in here.
>
> If there's still interest in doing this, happy to help out.
>
Sure, I will come back. Thanks again for sharing.
~Tarun

> - Frank

