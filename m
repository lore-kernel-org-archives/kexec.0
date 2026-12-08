Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB45660A2605
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 21:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1AIB3ioY;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NQ3sie3D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:Message-ID:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xB5k5Uf7YXkrq6cocFp3t6oGB490uRx2AXJtmmdhJ7E=; b=1AIB3ioYMEyfuA4VoiFIulDJg0
	GPfXgldKh57NFctoXTh8RBwZB30iUP7oqfOzM0UI8wqrUHiUyz119cBP3CxSG5/YXvlbme2TAi15E
	+XBz4cOpHZmpl3Wabis6Ol03a1G4KXggUfaQ4d+DGFLrLrogd+n2RndoZ5+ExXRRI6HG17QO5zqe5
	NQFZkMQuI8I+ApMn0DnIIBVKeEl3fWKeZmqmedUe0GV0zptjCHK8VyAX9eRgw3hr1i35wfXd8pI4V
	k8YzT/+LpUvT2ZUS70Me2oFN/z0JgdSdlPXT1WzSFckWxy19aSL8DooZcYunDGEzyiO7C3vH349xe
	EWQNFcfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2t8-0000000AR6p-1Kqf;
	Tue, 08 Dec 2026 21:38:18 +0000
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2t4-0000000AR4O-0qU1
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 21:38:17 +0000
Received: by mail-yw1-x112b.google.com with SMTP id 00721157ae682-8b5c0d8a835so3576457b3.2
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 13:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796765893; x=1797370693; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xB5k5Uf7YXkrq6cocFp3t6oGB490uRx2AXJtmmdhJ7E=;
        b=NQ3sie3DYIhikZbUddmdwEW/nrONJ8qVN+cGw3W/r1yIxUIInlIHkfrmiWpFD627L5
         +PfONOHwaQ2eXjJUlmnXadqaV0bnihu0ff5pzXTNDR0J+1MKIxCsiBSEewS7wYxozFJg
         Yp1bWhCm9nVRe227gbQ9voA3heg2SIobyj2W0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765893; x=1797370693;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xB5k5Uf7YXkrq6cocFp3t6oGB490uRx2AXJtmmdhJ7E=;
        b=g4mqIL1RXTIRIEwLkEGR6VZRfB3EWOFzpNY7F3UjwZ7t9FXHr4J9NwWx9rKjdWcx4F
         RIvh7EZNzrxOQliqP/jsIH3x5uqYA6Z5yjWYArKjtyRWj6kdNY7kQjDpJdEhWfRDRyut
         hgVLSH4HoKkhFuaQWXL+hwMgEqv729iFyq9SpuJcPP4GlxEzfq36v8+jV5egvaAPbwPO
         gtxrGDGXMToJ+Su+AggcOzEcpiWR0PK2puf4xZbWBkAtA/OvcCOg3bXS4IF9InrDe67y
         4j+LMfONTv7jssaSDL5gRoguuk+cVSoxQhTfDt+kSF02lC3XmX9b8ggJ2sPkpx7rafcG
         vgYg==
X-Forwarded-Encrypted: i=1; AL+hErFIo+KcDCXZJY2VrA0xa1m+QC5U5jP+IBUH9jBcxR0VfjRZzZVnwhCZikTj4dkUsrsHNcCvcw==@lists.infradead.org
X-Gm-Message-State: AB4q+uG4ViwgVSJFeJAMGKiM7XjH2eUbec0qB7rWLIoOpZDmPSZFlMT4
	6js8FSwpuAHhQ/uz2etmcwK/JkLNj4jEQApMTE9GLu4sBoFYvbA9BpmQ9IqhjYLuseE=
X-Gm-Gg: AZFdTZcWsKCqQDpeY41GOCgOFzyvriDlFDJGeV1omR4AEZE1O1jzA1tPXFgWpXXvkeE
	5z/KmVpT82ppIqfAhAxn8g/mRvvFBR/yatHrQP+ttfK8Kr1jV4jy/AYfrLIDtkr7rLL6gHhts5I
	iGRLiOeMnn78QchikG57c0yD7Yp/H+kAtV/HJ7HCK6mHEULS6IJTl5Z/W1pYFaoJSndN6ZWMRQk
	wfR2G1/HQYIwVsuEk56XPsn3a3MzwNcifCr4QfKgDVArbKppqb81iyEEql20Jx0WtOn9WeVUiDt
	iHmUlOiC4lTTPywfOBLJ3kcAaXIx1iZUAYfCdlyIO/B8sbdtGmT7vnFwKyB0tgtonph1kafwpXv
	yfgpkB8Kjr6O//CgCU14fB6EZX1AQ+Y4OO1J0mxpfAiEvqgkUuRjryfgdpXJOzflXmvf6ynG1zb
	Zsvt3uAq+YYV5UgZ/aJI7pwTT4e2+gdFkjTXzDXyCXj9TFTUYZEKSCY90TG1YQwju2R1L/Wnn/o
	MjsystBFpLlB3PWtW6UAV79EvsfjgZ1XbQnd7+Ok62XGgdHKQgDcTGdJVZoE7OVv8HrX2VV2k+8
	Prw+ZnnYhXR2F5rq3JemjzFrVeP7mwDQDoZQU2aYsad7Mccod+lv5cPXaNYxtq+z3NhPwEumB1Q
	OUrIEVNoUXDtNqy8gZgdGGJdHn7DKiL6XlrrhTOZkvMxjIgHsFoioGiYuYNLKWEJuRxbsrq1GBJ
	aZJPAZJ3FiOhWzGjihYRbZQEsGWGEm/vn5IArZjhasYREjPw3DaOkVjSf8wuvVQUbubDLeWJ4i/
	Zem9QGg6wxtQPvbThM=
X-Received: by 2002:a05:690c:12:b0:8b4:d621:8849 with SMTP id 00721157ae682-8b7359e56cbmr3726257b3.15.1796765892647;
        Tue, 08 Dec 2026 13:38:12 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364e957csm1733217b3.1.2026.12.08.13.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:38:11 -0800 (PST)
Date: Tue, 08 Dec 2026 16:38:10 -0500
Message-ID: <cover.1796764253.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/3] crash: Restore 1M crashkernel offsets on x86 and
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
X-CRM114-CacheID: sfid-20261208_133814_258089_D476BDE6 
X-CRM114-Status: GOOD (  16.38  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

For context, I ran into this in practice when testing kexec/KHO code,
and was rather bemused by the error given.

Patches 2 and 3 build on patch 1, but don't need to go to stable.

v3:

- Move how I ran into this from patch 1 to the cover letter (Baoquan)
- Explain in patch 1 why x86 is the only architecture that needs it
  (Baoquan)
- Use plainer English in the docs and changelogs (Randy, Baoquan)

v2:

- Fix the s390 note in kdump.rst (Sashiko)

v1: https://lore.kernel.org/r/cover.1796416344.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1796675686.git.chris@chrisdown.name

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


