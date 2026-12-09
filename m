Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518C0606A320
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 02:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2HYgUeoR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6aKEWfB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/UioXWRzsgkuruwRSSGDgYJT4jzHnBiyvPqftDiM69s=; b=2HYgUeoRo3fq17
	ob/+iKIzh07oCfSHYnaeb5g81qBSt1kmgSLK4LflbSk00g5LZXmH1BEeGk0j5UVInOITamhuViei/
	k0mBCAXaMfRaPbSb8cYVH5pdxfZijkyz+qw/WlvJVAQmnQ38nQNGTPrd4P5gUwM2tqXX3MV5wlKmC
	K3n/MIurTt+9EhWNJRDoUuiZ1dWPsXESZdVKKM+1MO0sKuxUDEx3Ml/PTC4rEBhX+x+3rcHpbYu8u
	v/72ZBxVJrD6fYUkRKEURB8CUIBrovMqDqNKOStJjdx2flMjdThxuskYtWHj7/5e/7lAtmxtCoRVn
	eNEGshUZl/jDFTkd4stw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7mu-0000000Al9f-0Bl3;
	Wed, 09 Dec 2026 02:52:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb7mq-0000000Al9A-3v3r
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 02:52:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6816A440E3;
	Wed,  9 Dec 2026 02:52:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02C541F00936;
	Wed,  9 Dec 2026 02:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784728;
	bh=/UioXWRzsgkuruwRSSGDgYJT4jzHnBiyvPqftDiM69s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C6aKEWfBnDHIDBfSSzst/+GSKqLlditCS34R1cR0A4AZr9FUK0G6bPbARuTsR+wWZ
	 83VIQKyABsNMCaaxrIQXDFRFeznuIMLe/g/jtnqe7UPNaDPUTK8ioHoO7y81CyAIi3
	 3EHXuylXFr095yIieU2RmKxVsajhk9+P20wsMclhsK5YJ9NBh+97ZG3DAWkCai8I+l
	 6FdUhvJslFaF43ud6vATeqw71owgx0H5idHTWqYe7gce7LRMqysy5zKsrETcm9BnXA
	 ZMXOZtwWzyAfuM6Z4tXQw/QACia8nn45mq+2wwx+RA8X4A74y/dIewmCkwVKlrY8TD
	 JHH29XnBh8BWg==
Message-ID: <sashiko-outbox-257915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/8] crash_core: fold duplicated memblock arch hooks
 into the weak default
To: "Wandun Chen" <chenwandun1@gmail.com>, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, robh@kernel.org, baoquan.he@linux.dev, rppt@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com, pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com, ruanjinjie@huawei.com, devicetree@vger.kernel.org, kexec@lists.infradead.org, linux-mm@kvack.org, conor+dt@kernel.org
In-Reply-To: <20261208024932.2843062-3-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-3-chenwandun1@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 02:52:06 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] crash_core: commit message claims no functional change despite
  riscv fix
--

commit df021fd0f2545bcaad7ffe4065f8fe16ffa772d1
Author: Wandun Chen <chenwandun@lixiang.com>

crash_core: fold duplicated memblock arch hooks into the weak default

This commit moves the duplicated memblock-based arch_get_system_nr_ranges()
and arch_crash_populate_cmem() hooks from arm64, loongarch, and riscv into
the weak defaults in kernel/crash_core.c under CONFIG_ARCH_KEEP_MEMBLOCK.

> No functional change.

[Severity: Low]
Is "No functional change." accurate for riscv builds with
CONFIG_CRASH_HOTPLUG=3Dy and CONFIG_KEXEC_FILE=3Dn?

Previously, riscv only compiled arch_get_system_nr_ranges() under
CONFIG_KEXEC_FILE, while arch_crash_handle_hotplug_event() in crash.c calls
crash_prepare_headers() under CONFIG_CRASH_HOTPLUG.  Without
CONFIG_KEXEC_FILE, it fell back to the weak stubs and returned -ENOMEM.

Because arch/riscv/Kconfig selects ARCH_KEEP_MEMBLOCK for CRASH_DUMP,
moving the memblock hooks into kernel/crash_core.c fixes riscv crash
hotplug elfcorehdr regeneration when CONFIG_KEXEC_FILE=3Dn.  Dropping
"No functional change." and noting this fix would keep the message accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208024932.2843=
062-1-chenwandun1@gmail.com?part=3D2

