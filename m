Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7835F606A33B
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 14:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N7pr69FI;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cTDR9f98
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=; b=N7pr69FIt043eDSBOlnW0WrHTm
	P/bpQK6XIPzirpNmUpXD7p3sD+TFRIq6StkZsJwC5TLbhcKrgsdkhHuGx3YJpM8G4/dTccRE75PgY
	L3BYGY6KkFJLrvVCwlq1a5tIWOdzLIqxc4wuNYn+ulsScB9xyLFMG1ArfOOVmjNERvQP1Jg0vnYAv
	rN1ISr0X/OjqVFGF/jdsFLdcBhXB+6GBgtbwy31HH1ZqEYAWmnlErOX4F9p2uyF8h7613WWEHGD0w
	4KA6Z+zOZTRKmssp6G6OB1sxsQFG7+uPlSwnkGqi5Ue82/UNsMjfGCO21rf3+OvnbZlhbrqE9eygi
	JbOhn5tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZtX-000000061Op-0lpZ;
	Mon, 07 Dec 2026 14:40:47 +0000
Received: from mail-pg1-x547.google.com ([2607:f8b0:4864:20::547])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZtU-000000061O9-1C3w
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 14:40:45 +0000
Received: by mail-pg1-x547.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso2266773a12.1
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 06:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654442; x=1797259242; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
        b=cTDR9f98iGiAvxdXr0OyvMuO05q49BZ1Xg2RcW8MciTwe9ev5SIqap8Tw1+uv2JPXo
         gFOgU0AUzKOu9JweUH4CvnfUHpbX8rYbeE3rEtH0IfPgi9KfveGtPpuaDIcgVIGQbhJm
         97ZbqooRqI7UfgrOdc3V9gWcECJ7X/zdP07a7R7Dfyjfq3JHe+E1EanKrS/KY4UDXJOZ
         YV0b9l34qkBfULhsgD9lnLfzQCgU1FvPDtO5FvxVf/nJ7YaXUW/p+//EUqbWSH+gef8B
         zCiUxWgL4HhW6jo4p4veJ0FoF/sEsvNI2CJvQIWcGGRg46p+2oQE2zD536yBVskAqjEp
         3oug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654442; x=1797259242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
        b=dKtSeAIrCl9fPANNfS50m4D0ReMU4yG+1XcdiALBEo4wyV6alBSBCZOlqy38X215xJ
         coL+By+1B97SdV578T+dcVnz1Nr3UobApf03978nTllbbQkOkjqoVpuUA1vaLVBgl95k
         BBottMFO/kIJXVQ7pmnD4gM+mJ4wJlFBCWyagwphstQutzQ/b+vWgvoqEB6D3cNG4ccg
         Oqi0SlQEnkbKqvuL9EtJwgkN9MoAZ+i6L/KiWC1zS6Yos4qPcIFOWB34cllwoDfJyEc8
         N+xLZv7Xqf3rZlG3gTJBekj/yFaWaQl1TID7VskLH8r61C6Zg9FXItmxMzdKl3/0v5/z
         j7PA==
X-Forwarded-Encrypted: i=1; AL+hErHQ4wcU02MgsPwZrU3dkKFtj+hEXj8D3rscxinCr/E/Kn6E1Z+oRE2HtrxBQWj5SNYUqsAxDA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/RUtYw9G6tThWcF9pdkcrByvSLFaCqjSRUCiAsw3W0ID+9O+pD
	E6G90OL1QySYagjwsKEhxdLyBeg2s3s3WepsBlnb1PhvX9FYqbiePak5Db6U1VqxuB1W7V2+bK/
	MSLijNZqmGDrZ5k3DbiNA/a1yHg==
X-Received: from pgcjt10-n2.prod.google.com ([2002:a05:6a02:8b0a:20b0:cd8:baff:81d8])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:9684:b0:417:df56:5b7c with SMTP id adf61e73a8af0-417df565c68mr3864505637.16.1796654442213;
 Mon, 07 Dec 2026 06:40:42 -0800 (PST)
Date: Mon,  7 Dec 2026 14:40:35 +0000
In-Reply-To: <axMgXKkaFfD7OKoG@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-2-suseendranb@google.com> <axMgXKkaFfD7OKoG@chrisdown.name>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207144037.2079479-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 01/11] mm/cma: clamp multi-range search to 4G and
 honor memblock flags
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_064044_321818_4BD0F286 
X-CRM114-Status: UNSURE (   7.38  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

Thanks for testing this, catching Mike's 4 GiB fix in mm-new, and
carrying the pared-down flags fix in your series [1].

I'll drop this from v1 of the extmem series.

[1] https://lore.kernel.org/all/d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name/

Thanks,
Suseendran

