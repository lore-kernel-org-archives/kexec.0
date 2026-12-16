Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B54606A31D
	for <kexec@archiver.kernel.org>; Wed, 16 Dec 2026 19:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qPU7ugso;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4fI++AS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1BmNMdOYZlubRFd5uRoZw6fRnJuDkFlkxfH0Y2ppJDo=; b=qPU7ugsodgo5+B
	j+kHJFBYUlqfeooAboVxAuFz2Jr/xtltmFryQ6pA44GSO0MnPnRSL+o8D6N76EOeNF0oatnhKgQjW
	wFXlKKdDFSKqzQWqcMSVy1BmQmUFlxAXKK21ESkdi78WR2S1iZ9XUtfosypmZhPlCLZNwZu/Wdnfn
	EmBiuevmFmJEvM9OEBf4NfXjEMfmBnUGno3SsbihEwF/ph7RpahHrj6Ofizp2GBr7oXjxibRKzQWo
	IdopaT2CirP6vSDoJeUy5YvQfzoCLQ9SdSlvjnqDry/Lf0Iz/MEE0IgA8hiUvsCm9IepV97JEcPIh
	r+DAriswgIptuu8n83cA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdup4-0000000Ex7j-3NIJ;
	Wed, 16 Dec 2026 19:37:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdup3-0000000Ex73-1U1e
	for kexec@lists.infradead.org;
	Wed, 16 Dec 2026 19:37:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BF2DE6191B;
	Wed, 16 Dec 2026 19:37:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5C011F00936;
	Wed, 16 Dec 2026 19:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449876;
	bh=1BmNMdOYZlubRFd5uRoZw6fRnJuDkFlkxfH0Y2ppJDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j4fI++ASSqmBsdxdHpDbiieh2iEA/rxGKuSXf2+jZTctUweHKgGdrhw6hDzCWPURc
	 TGctX+P+/Jr1GysmR36dQq4a5fQS5zKtxYN0/PDyuuqsh0+avcvC6JeK1LOKXSCGOe
	 Ns+C4uxUrrM42bFA8VgQq1zoZez6tlh8qFjDRM5KgjwVmTRv6u3ObCxWanEcxOlVk/
	 ag5oY1l+zkiM97RiE+0B9rsF8JKGKJ7qRr3h/Uud272PPguU3TzM55q6eGBNMl0T6o
	 2C1otmyFuoAo9g9gSPfL9USDcbMUXLpbVG6vg1ktT2sfK+2a2ffTCdG1cLuXxiBxz5
	 XxWNErj+gCsFQ==
Message-ID: <sashiko-outbox-273748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] x86/kexec: don't write before an omitted command line
To: "Hardik Garg" <hargar@linux.microsoft.com>, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org
Cc: hpa@zytor.com, baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, akpm@linux-foundation.org, vgoyal@redhat.com, kexec@lists.infradead.org
In-Reply-To: <20261216193154.43677-1-hargar@linux.microsoft.com>
References: <20261216193154.43677-1-hargar@linux.microsoft.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:37:55 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> kexec_file_load() accepts a zero cmdline_len, in which case the command
> line buffer is NULL. setup_cmdline() still passes it to memcpy() and
> then terminates the string at cmdline_ptr[cmdline_len - 1], which for a
> normal kexec image is cmdline_ptr[-1]: the last byte of the boot_params
> structure that precedes the command line in the same buffer.
>=20
> That byte is padding and the buffer is zeroed, so the result is still an
> empty command line, but the code writes outside the command line and
> calls memcpy() with a NULL source.
>=20
> When no command line is supplied or reused, the x86-64 bzImage loader
> in kexec-tools passes a single NUL byte (cmdline_len =3D=3D 1). By contra=
st,
> u-root's kexec command passes a length of zero to kexec_file_load().
>=20
> Only copy a command line that was supplied, and terminate the result
> only when it is not empty. A crash kernel's command line still has the
> trailing space of its prefix replaced by the terminator.
>=20
> Fixes: 27f48d3e633b ("kexec-bzImage64: support for loading bzImage using =
64bit entry")
> Signed-off-by: Hardik Garg <hargar@linux.microsoft.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216193154.4367=
7-1-hargar@linux.microsoft.com?part=3D1

