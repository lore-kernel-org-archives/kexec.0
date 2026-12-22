Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B48606A33D
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 03:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IQIf/i6w;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjU8S/3N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zEd0niuggeUYp2QM++4yYVvGv2xNiRcFWcILClCEIS8=; b=IQIf/i6w8GjTN0
	nrPGE7HakT4rZqoGo3BrUcyiJq+yq2swFUal5v/+Jl7cUJRQs7CMdchhvF5agI6MOpslqtQLVAwd8
	cgI51XHUlR889A78tsnFn68nDGxU2992CmDq6r2CjIainIgNPS7OOwO9JWlz4Jd7U1uUFoshJscfp
	UDdcItwO7hU2ncBodIJAPYo7BLFlm41Qe8wJaiRsJrSbwyFBkdSmHX2LrF8jvHAy9kFwIQZJ1rBw8
	+p4dUq5aUgu8Xr+99NnTXoz51Kb3tj3aDCgUbX244fLIay8FpxPYNoaPMfzqxpix6DKZleOLxODqA
	jrC6dGj8w7wKYEVcFvOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqg8-00000009aqt-2nQ4;
	Tue, 22 Dec 2026 03:36:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqg4-00000009aps-3Qr5
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 03:36:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3331540817;
	Tue, 22 Dec 2026 03:36:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6A071F000DC;
	Tue, 22 Dec 2026 03:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910600;
	bh=zEd0niuggeUYp2QM++4yYVvGv2xNiRcFWcILClCEIS8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=OjU8S/3NdofUo+QFvNoyUV/AKprtLp5l3u7+RZRmqyhA4igtRFs0X97kx9MvOC+Vr
	 41RWVx/zZlNrNCeSbDQCE/wrHKgaNnRuQgm4VT5Z1KxmHp37ciAVzC6feWFp+YnUUL
	 jEqWULFvfudfOjp7RkiVpsMrrnrbVQMUSQURV99SE8i73G9s+sS/8WBwn52B3tHMRo
	 6YALVj3lAKC/D1T3HnJEkCp8V7gc9hkCJFfUmUhD/xL5cNpEDvvpe62IM/2s+EJHTp
	 0efk7MauRWS6NXlVqOnt5FkmpgM3TnTvDakl/dmmYrhjOcrRTOAZKxO/0T3DNP9ysh
	 BXD+FWDDQEulw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/3] crash: Don't report a misaligned crashkernel
 offset as memory in use
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kernel-team@meta.com, sashiko-bot@kernel.org, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <4c84a50d9a7baf833e19bce790fdcb759d5f5bc3.1796764253.git.chris@chrisdown.name>
References: <cover.1796764253.git.chris@chrisdown.name>
 <4c84a50d9a7baf833e19bce790fdcb759d5f5bc3.1796764253.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 22:36:33 -0500
Message-Id: <179791059380.2593083.15318235090991922020.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=489; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=jifFnhIAHN002cHX7np2o8MGyF7aEJpOA6AzHGupCqc=;
 b=kA0DAAoBu3coTNtzet4ByyZiAGsp8EShZZGlPH2NldzmxJAeum6H0h9Cdg3bzpNicA9FoGokS
 4kCMwQAAQoAHRYhBEExqpPstG8a8H82Yrt3KEzbc3reBQJrKfBEAAoJELt3KEzbc3re4kkP/jtT
 9sc8SWheEhNWKlrM+NF55Z+cBTBGchgPHUnEYnzUBaDmq1VnY/HOm+ZU6OLVLBKnyNYW+9VC0IN
 hnU9aNpUAK2zYB7xvbxGhcDoCa0lCsHVitNkaSJRmDwmaC3Xo+zJRCIqn38h1icHp2ybbaLbSTZ
 ox0qydTE4ewiwhvgp+kAhmqjyhn/Blta0nXt9In666PLWtHI5dRW5Pd+QJE9HMrFxkvK+Tw+ize
 cUEWkQ9QwNf63LbJiDVBGObg3lFwNDU/aE9lP3EfrBM8h1qnC+iu2EogymAEgBforcJ0ys20Dye
 wKtypVJW/tVJmOPOtGfdev1DJ11Flph6BxuoJyPDpiGiAPFblGRGygI+0O/3TAC00zgHZ906WLQ
 fwVuzFKFqi3AnNTBY+4xJ6Ab4+8sVg8W3tNqENJesIMmhFrEr4hERWqIK3TGockzIwVtO29/w/h
 hdy1j7amKZuMjEa0W5BcqfnDhm8p7ol4JYJ8aNYwAoUVOh5nI108Gxf2dnUPzTEHFVcmuqb12GA
 +tYGqwOjiX7ju3XrE+5M4yQO2dSAchvGtbWrFwQ5jGYFmwnx/KND3O1CcafTYgt40OUQ0fukaxY
 tHwEpPm2ZPwhvujcNPhn8SSDYWMCxlPBKugmCPJHDnPCnH4HY++o6ZKdP6eNG+omJSF4hyjVoTO
 hkGog
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 16:38:13 -0500, Chris Down <chris@chrisdown.name> wrote:
> When the offset in crashkernel=size@offset isn't aligned the way the
> architecture requires, reserve_crashkernel_generic() can't reserve
> anything. Rather unhelpfully, it then prints the following:
> 
>     crashkernel reservation failed - memory is in use.
> 
> But the memory isn't in use, the offset just isn't aligned.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


