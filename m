Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A0D606A31C
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 20:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QeBS26ND;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dVQh/lnq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:Message-ID:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/1Xxc5zBFIiN2g++B9WcUukMJbI+BOohwWaGkC+3MhU=; b=QeBS26ND8rAkhLBfw8uqjXi/qn
	LotfKFztnBRd7poBB/uXsSLKYNP8LtKK9MO/XFffa3ntLBBJTKCYyOSjYrQBJIM4I/PS7bevRqSzI
	txj1/fcdxx7aIyf9u1eORQyGLARihPLZv1tZWtTfClEzPUZrO3kJ7AYPDKJoUg9G7uRVAZA1wYx4k
	JiJSVr/6HRz7zP04mEWfhGCPs17au6rPKLEa1mNhau3FOjZ9x7yoiPdsdgXsQlMCongWABFpdN7hV
	qYuNHdNXtRrHQ2L51OST45FkbeDzDt0tqJprl7ntjzw6LvewhcbmmfkBfsNwiqYVsnWARsZ5pNAF4
	mcqDgwiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafQk-00000007F9k-2yqo;
	Mon, 07 Dec 2026 20:35:26 +0000
Received: from mail-yx2-x0a.google.com ([2607:f8b0:4864:41::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafQb-00000007F7N-3QTG
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 20:35:19 +0000
Received: by mail-yx2-x0a.google.com with SMTP id 00721157ae682-8b35e6f613dso8867997b3.1
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 12:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796675714; x=1797280514; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/1Xxc5zBFIiN2g++B9WcUukMJbI+BOohwWaGkC+3MhU=;
        b=dVQh/lnqMZTy3rf9VjS51PY1bzDNm3T76rWLSpRp1v45D1g7XjiS8TXMydr4lSukqG
         /Hygxv2xaN0LAYpFRUHjKv7RFfYhzHYHXhPpRrRpzljfRvJIGiAP1q+zYHVd2aGxVvCw
         4bxQLng/gzwjHq6a4CfSslqHRlYwzlPdg+Bso=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675714; x=1797280514;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/1Xxc5zBFIiN2g++B9WcUukMJbI+BOohwWaGkC+3MhU=;
        b=FpxYgbcV9mRzHmh4Uw5yQkBpZIHvJclF27nPixHQcJ0jMAyzzu4qal+HVdW65klitm
         bH851ImjoS5Ed7gMxQ/M+dvQmsHgfSkKpF5pGVyhV6X5OWf8bFjPSsHeyHIJbaXOVwEq
         9BIKcTsPecoTUYvJi+24X4BJmhHwx+sLxBW/Z+DM1/VuzN9EHOztzUdZEPdMAVuTnB54
         OPGxRgyfiZm0RpqyIL5KQwci1PIG3/FYBaqIJNRfqPKgjpiTLRgnaMlWcoE+uYw7mxwZ
         kYMYMyWEPGiqPW7qaatc4zI18Enl834BiJEe0/rjy/1ZSK2z418iRAMK3kAP97yFeUlx
         XXlg==
X-Forwarded-Encrypted: i=1; AL+hErHbEH3iogFmeiYQWgYjgzxz+dY4WymMIq53f8RhpPdbw6mrH3PG+OyPOFsMUN+wGRXOLgXvUQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFT/kqqw2qyoi2y0GAnSIdM+KPd9UCve2U499fNeqjv4hPZv3n0
	S5gFMWU4xE8lS5HNZxjQUMVunD59CMIC6K+blNwlYrXz4ROpMfKwjB1a68hJhGtoE2Bq4TyYNBC
	/IyrW5QXzrVhbT6B/7g==
X-Gm-Gg: AZFdTZcwDvQqIWGLZQxM1kvm56ikd11efgfqFuFjPpcxV6FIjeSQfGLRtXjVmArKSlY
	YCXAcuSlbxZkju0i0/gBbRHd22yl14mvMNBjTDHV+UmqlPic9+9xNdUXPViZ/uafRypZWRpLu+Y
	GA3K4GNSYim275/8D2USu2bic+1JPLislotmdrkZMzQW+xq7s6DSYn9GFaEj6QWej+uaBEYx+hm
	vkTMkGbRYKX33oGM18kRIkx+TDWE5tJcQ3pdhOqbhWgTbqOzDU/oOVmsSRyJXtSmmZ/la43Jrg6
	yqe20z98IOqgOQ4c1FBbZU+EIao2VP4wozcSqZJOVafGOTG4FRxdnR59fPOm25xsMbViKkzM9+8
	RvwnQkHEywf35C9xqCTbG6MN4jfBoJxhEyzAB4N0s9vWdO0augbJmLJnti6BrcjU/zECpEMnW+Y
	d/okuhPTtNSOtwnuYse0A/+HURpY+ckRYFj/4pFMUsNwMLBlbBAc/JaubQ6NVIDgvGQcsHTjbLc
	AZEcDOfMmCMXEE4/GS65SJN6+HY89TCvKQxV6krhbrK7L4Mjbsl70uIt/B+UWIE0hKMe0DYuHtq
	FgU0c6DxaBn/qMU0v04A6TdqT9+Kb58iPQs7AEXcqC1nAmgGm59GdgZclLpOKycpn9DNs8es3Kb
	diYXgsyoJlWV5DGU6jOkv/YBplJTCf4JrOzaMdo04yJHMKxozvd3ENcFypbnauZlbRL3yQaGSGE
	zRYGSSgQGUC0/ENJDd8AlQRU8CzwifcyB4d6diZrt9Uw4Cuwnka+byJEMVzG22UbAQuAhdWb+GV
	g+OjcceoWchIBzTOTMD4/A6FxGS1ZruI1uIk1DURvMu
X-Received: by 2002:a05:690c:6d0e:b0:8b5:bc99:8603 with SMTP id 00721157ae682-8b660d97a17mr51168997b3.53.1796675713953;
        Mon, 07 Dec 2026 12:35:13 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660df4977sm51070957b3.37.2026.12.07.12.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:13 -0800 (PST)
Date: Mon, 07 Dec 2026 12:35:11 -0800
Message-ID: <cover.1796675686.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/3] crash: Restore 1M crashkernel offsets on x86 and
	report misaligned ones
To: Andrew Morton <akpm@linux-foundation.org>,
    Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    x86@kernel.org,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_123518_123690_AE60AB3C 
X-CRM114-Status: GOOD (  14.61  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since v6.7, crashkernel=size@offset on x86 only reserves anything when
offset is a multiple of 16M, and the kernel just says that the memory is
in use otherwise. Before that, any 1M-aligned offset worked. The result
is that unfortunately, some existing crashkernel configs stopped working.
Of course, they are in the minority, since usually most sensible people
would set it to powers of two above 16M... but anyway.

Patch 1 fixes that by asking for 1M alignment again for an explicit
offset on x86. This is the one that probably should go to stable, given
this is a somewhat unintended behaviour change.

Patch 2 reports misalignment, since previously we just write that it
failed, with no docs or message to really help the user understand why.
The new message gives the alignment the offset has to meet, instead of
claiming that the memory is in use.

Patch 3 documents the alignment. kdump.rst currently says that a
misaligned offset only wastes the memory below the alignment point, but
on x86, arm64, riscv and loongarch nothing is reserved at all.

Patches 2 and 3 build on patch 1, but don't need to go to stable.

v2:

- Fix the s390 note in kdump.rst (Sashiko)

v1: https://lore.kernel.org/r/cover.1796416344.git.chris@chrisdown.name

Chris Down (3):
  x86/crash: Reserve crashkernel=size@offset at 1M-aligned offsets again
  crash: Don't report a misaligned crashkernel offset as memory in use
  Documentation: kdump: Mention that the crashkernel offset must be
    aligned

 Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 arch/x86/include/asm/crash_reserve.h            |  2 ++
 include/linux/crash_reserve.h                   |  3 +++
 kernel/crash_reserve.c                          |  9 ++++++++-
 5 files changed, 26 insertions(+), 7 deletions(-)


base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.56.1


