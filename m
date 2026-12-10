Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1720606A32D
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 16:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ba3PoyN3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=et9MRqdO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JSHhWZRTchHIrLSFVUCZb6+P4PoZwF4ezcE82wRB+U4=; b=Ba3PoyN38QY7kR
	znn1gxuzawgRpRXQhJbrcCM4/L1TRVVeWNRysPKCmZsWQbm1lfqdJy8s6XNuFmbrZFE6veYvPO6lK
	ndVmeet8geuy1g4N+vZTLhc7C5iOsQA4DcVs2FdA2rTgUmMGeQcryEAwZ07Oxy+hj2dibAjdPUNBG
	H2ufL5/lMwyUHS43G/sDiC9OUZfRMKveV7Iyo2Xwn9t2UbRdNMJGuolSA3Hxuqii36Kyypwg8vpQe
	3nf7Mjvt9E6YUEkvVSOi0YS/m0mNcMpA7RFbrhCwPjTPj0LHJ44v6304fbGLlQTfQPAkqNVMqwV3p
	e62VZ3Mqbkc42clUAB5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhEi-0000000G10L-2UDG;
	Thu, 10 Dec 2026 16:43:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhEh-0000000G108-4AdQ
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 16:43:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BAB9F41646;
	Thu, 10 Dec 2026 16:43:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F61A1F00936;
	Thu, 10 Dec 2026 16:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920995;
	bh=JSHhWZRTchHIrLSFVUCZb6+P4PoZwF4ezcE82wRB+U4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=et9MRqdOgM8HHkWB9Wci4jP14SD6BKGO1bJgv7SIk5ABB+aAnejvo1mvjGHmqHm0E
	 eBSOSmN2kwAk5wGNjA5qVBTfqZOlL/aaem+heZeoQbNFA1hBgU0J/dy3PGZXw8dO1C
	 2ntU4prQGVZ3ljf15IngbabDi5PfgbJtthV7GRNUP2xhrXMiPMK1v5jLwlBazcFgnU
	 L1zZ02PBgoZLrr/QaV+oT4f9M0t3BiUiJJR9DTeU7embLOkRU9AUwE+pBzX6mHgIoG
	 xQg+yK4NpC0wHGmMPI7HpmxJ+6k08nC+2MDA5ds1rGzLZYjEgUcluCIkAPnmqucTNn
	 DQhYvPtJLuvkA==
Message-ID: <sashiko-outbox-261649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] riscv: kexec_file: use 16-bit accesses for RVC
 relocations
To: "lite luna" <NicoleBarnes6102@outlook.com>, =?utf-8?b?cGp3QGtlcm5l?=
 =?utf-8?b?bC5vcmc=?= <pjw@kernel.org>, =?utf-8?b?cGFsbWVyQGRhYmJlbHQu?=
 =?utf-8?b?Y29t?= <palmer@dabbelt.com>, =?utf-8?b?YW91QGVlY3MuYmVya2Vs?=
 =?utf-8?b?ZXkuZWR1?= <aou@eecs.berkeley.edu>, =?utf-8?b?YWxleEBnaGl0aS5m?=
 =?utf-8?b?cg==?= <alex@ghiti.fr>
Cc: =?utf-8?b?YWtwbUBsaW51eC1mb3VuZGF0aW9uLm9yZw==?= <akpm@linux-foundation.org>,
 =?utf-8?b?YmFvcXVhbi5oZUBsaW51eC5kZXY=?= <baoquan.he@linux.dev>,
 =?utf-8?b?cnBwdEBrZXJuZWwub3Jn?= <rppt@kernel.org>, =?utf-8?b?cGFzaGEu?=
 =?utf-8?b?dGF0YXNoaW5Ac29sZWVuLmNvbQ==?= <pasha.tatashin@soleen.com>,
 =?utf-8?b?cHJhdHl1c2hAa2VybmVsLm9yZw==?= <pratyush@kernel.org>,
 =?utf-8?b?a2V4ZWNAbGlzdHMuaW5mcmFkZWFkLm9yZw==?= <kexec@lists.infradead.org>
In-Reply-To: <DM5PR20MB21341D41C09926D7E2CBF70CD2542@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB2134A2A82E6EA1D89EC1C0EFD2542@DM5PR20MB2134.namprd20.prod.outlook.com>
 <DM5PR20MB21341D41C09926D7E2CBF70CD2542@DM5PR20MB2134.namprd20.prod.outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:43:14 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] riscv: kexec_file: missing Fixes trailer for commit 838b3e28488f
- [Low] riscv: kexec_file: Author and Signed-off-by name mismatch
--

commit 151e407b988382e5abd314ec76b2cfa5b422b4c7
Author: lite luna <NicoleBarnes6102@outlook.com>

> riscv: kexec_file: use 16-bit accesses for RVC relocations
>
> R_RISCV_RVC_BRANCH and R_RISCV_RVC_JUMP patch a 16-bit instruction,
> but arch_kexec_apply_relocations_add() reads and writes 32 bits at
> loc.  If such an instruction ends purgatory_buf, the access runs 2
> bytes past the buffer.  The in-tree purgatory does not place one there.
>
> Use 16-bit accesses, as R_RISCV_ADD16 and R_RISCV_SUB16 already do.
>
> Verified in QEMU virt with KASAN, kexec_file_load(), and a temporary
> KUnit test on 2-byte and 4-byte synthetic buffers with adjacent canary
> bytes.
>
> Assisted by Antigravity and Gemini for analysis, patch drafting, and
> QEMU KASAN testing.
>
> Signed-off-by: luna lite <nicolebarnes6102@outlook.com>

[Severity: Low]
This fixes a bug introduced when purgatory loading was added to RISC-V
kexec_file.  Should this include:

  Fixes: 838b3e28488f ("RISC-V: Load purgatory in kexec_file")

[Severity: Low]
The Author header ("lite luna <NicoleBarnes6102@outlook.com>") does not
match the Signed-off-by line ("luna lite <nicolebarnes6102@outlook.com>"),
which makes scripts/checkpatch.pl warn about a From:/Signed-off-by: email
name mismatch.  Should both use the same name and email spelling?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/DM5PR20MB2134A2A82E=
6EA1D89EC1C0EFD2542@DM5PR20MB2134.namprd20.prod.outlook.com?part=3D2

