Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F34606A32F
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 15:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aeUCIAOt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGc7Z6FJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RjukrjeN5h0NuPU8bzgoM4b8x1fm8P+mrKbtftgBmDE=; b=aeUCIAOt1gB9SQ
	RPBvqzYE+ZlKzLcViRYfltluJn1K7D2yAl48SaauTnis4f17g2RaJqqK2YLxjvNxIYexOIHVFDV92
	3ozdZDA3QSFTXs3Xga3Rz3HN8WnEMa+Ff5J+hdEOp6fqPQzBh+c0pmCqlKz19uAfmPuQhqMlwJrzw
	o7t5J1sV7vtMIP3DGV0xg5bWx2gre5gbBw3WKRF8xHgBuBFKH4KXkFwJi2hDeVm8RZz46ym1Y68I0
	P950g7Z3O4uCXGRDcH6aVuxYALNB5MeYMPJbdyQyFE3e8n6xULmBiS7tkAkDw+yi5TolWBO9nkNrf
	8g2XJOUqzfFGH5/oUszA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeD0V-0000000H9l0-2L1D;
	Thu, 17 Dec 2026 15:02:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeD0T-0000000H9ke-416v
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 15:02:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3760160A00
	for <kexec@lists.infradead.org>; Thu, 17 Dec 2026 15:02:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2AD11F01566
	for <kexec@lists.infradead.org>; Thu, 17 Dec 2026 15:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519776;
	bh=RjukrjeN5h0NuPU8bzgoM4b8x1fm8P+mrKbtftgBmDE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bGc7Z6FJ14LXtQMqX/gRlLUmDoAkWQv+ACdxHXfQ1gO3C40BEk1RQS8ELWHgFw0i1
	 cBI7WpEPr8+IHKsryyoVRB4cnNbTj6MWR5vL1UcrF9vJZtwG+ap1ccJ4ZR9Xj6FMUp
	 13UXo7ckev/pmTmnwutUup6LKifVNHXJzYzHmTdXOvKNVxi6QWT7zeYAxHAa5h+AZM
	 vbawBu7sEs7zX5AvWVyBeEoaDWCQOI0Y4a6RIP8LB5av/KXMA42EwajaR2yBXHSil1
	 h07MqHdGjyP4hnBqVfZLv2BYAHy4EHLE2oP2zB51Z+FOOGtD4pJEy/orWUtv422iF0
	 VtiMRMGn8sL3A==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso961225a12.1
        for <kexec@lists.infradead.org>; Thu, 17 Dec 2026 07:02:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGCxVwbysgiUA8Xvv0t8y2HF9kcEriZgggWX0nCWRYRSDrpfTQEKOdKGMWD62oHq337QV7pBA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEMx+ZII3nW8eeDkoRfzeTxMat3wiiUsVONftSigC2Oe2wGZM3g
	u8rwnKxSQRHsD1fTPYg6opH2v4DLN57DCiOd2XqWybWHrXIv0gTALRmI7UNDrwXhC94OxhIFRpa
	5r9QlfzNjDhsnyZA50sS0V+KlapJ26w==
X-Received: by 2002:a05:6402:2710:b0:6bc:a8dc:54d9 with SMTP id
 4fb4d7f45d1cf-6cb345d6ad2mr1192111a12.22.1797519775598; Thu, 17 Dec 2026
 07:02:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216102159.1434-1-kazuruuni@gmail.com>
In-Reply-To: <20261216102159.1434-1-kazuruuni@gmail.com>
From: Rob Herring <robh@kernel.org>
Date: Thu, 17 Dec 2026 09:02:43 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
X-Gm-Features: Aa3M54qUiNoYaPa3HnDqLZs3V2C7gLPvsiDIeewj5bCLoUuaYMnuVAMsLQu30Nc
Message-ID: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
	linux-mm@kvack.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 4:22=E2=80=AFAM Seke Kazuru <kazuruuni@gmail.com> w=
rote:
>
> Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> renamed the /chosen property that carries the KHO boot memory range,
> from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> together, so a kernel only finds the range when the previous kernel
> uses the same name.
>
> The property is part of the handover between two different kernels.
> A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> returns without calling kho_populate(). The new kernel then boots as
> if from a cold boot, and the preserved state is lost without a
> message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> The KHO and LUO compatible strings are equal in both kernels, so
> nothing refuses the pair. x86 is not affected, since it passes the
> range in setup_data.
>
> The /chosen binding in dt-schema documents "linux,kho-scratch", and
> no released kernel writes "linux,kho-bootmem". Restore the old name in
> both places, with a comment so that the name is not changed again. The
> rest of the rename stays.
>
> Tested on QEMU arm64 (virt) with the liveupdate selftest
> luo_kexec_simple: with this patch the preserved session is retrieved
> after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
> direction retrieves it.
>
> The fault was found with a cross-version live update test harness
> written for an ongoing study. The harness, this patch and its
> changelog were prepared with an AI coding assistant (Claude Code,
> Anthropic) and reviewed by the submitter.

The incompatibility was discussed during review of the rename and it
was a conscious decision that compatibility was not needed. Are you
saying that was wrong and there's real users in production?

Rob

