Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334B4606A32C
	for <kexec@archiver.kernel.org>; Fri,  4 Dec 2026 15:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cgfIBckQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzTMtpdT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oYlVDu9eO4IL8jy0wPc2O8aR9sty4qaq9+jgWWInhos=; b=cgfIBckQpJQLIExcKHsrQmCkN+
	s/iUfYH9s0WEEwZTLdEI0HLhELWF5AYlm75y/9CPPxJSzgETtSNoy7Novv3qY4BXiIcakYIAVZAf4
	Hf338uYCj1RW+dL2KVM4J2NC0zRdrIM6z5N4k4344evhLM3vupDjSbJ28zb7XHMzWy8JFZIUHHC0a
	2s5tk+fuCQ1RbPUg5OErSJH8JXB85d24b/1R9YUweM+uxdM98iKpYOdUHrX4g9Yo3z2lE1v0ZIPRD
	MTS8v8zUbpNIClzPOCUVo+L3T7QAQ+wCbKG0XDLotXqmzl1+inQU7hmCbY5+efIlStACjY1UO8fvh
	ecF/HACA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUwT-00000000i43-2rjR;
	Fri, 04 Dec 2026 15:11:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUvw-00000000hyX-03ig
	for kexec@lists.infradead.org;
	Fri, 04 Dec 2026 15:10:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2946F61909;
	Fri,  4 Dec 2026 15:10:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04E31F000CE;
	Fri,  4 Dec 2026 15:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397046;
	bh=oYlVDu9eO4IL8jy0wPc2O8aR9sty4qaq9+jgWWInhos=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=FzTMtpdTodcFS68pk4l8kFjKKmfvDBrj0d2qzXQF8HoFpsrtHJtrkcIW0EbUOg98D
	 VxKf9sCAKNnVH5wQgV8z4KkbGRGQA25GNVpwyXFm8/9AmpFAyA4ewVM2Vxm6VB+84N
	 5uMsg/nx45ccZ8dblf2QZ0I5w9Xts5jEIDKVmgT+Nflic53ep716fS9gs1dfORTWvP
	 W5aqrGDH8TftHcMrwj0yU5XRpUr3ArXdLqxObiv8BN2bUiY+xQqRccqxSxdzb1oNn8
	 vQRgEV5lq4nLSahSgSQbEK5EeRni7K3fkkYK1pJnfjc7iJqaesyQmgSn3ql/9Mf3Gd
	 l4uql4VTcR9PQ==
From: Pratyush Yadav <pratyush@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,  Pasha Tatashin
 <pasha.tatashin@soleen.com>,  Pratyush Yadav <pratyush@kernel.org>,  Chris
 Down <chris@chrisdown.name>,  Shuah Khan <shuah@kernel.org>,
  kexec@lists.infradead.org,  linux-kselftest@vger.kernel.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/liveupdate: include <termios.h> for TCGETS
In-Reply-To: <20261204123303.3067471-1-sashal@kernel.org> (Sasha Levin's
	message of "Fri, 4 Dec 2026 07:33:03 -0500")
References: <20261204123303.3067471-1-sashal@kernel.org>
Date: Fri, 04 Dec 2026 15:10:43 +0000
Message-ID: <2vxzik19t72k.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04 2026, Sasha Levin wrote:

> The unknown_ioctl_number test passes TCGETS to a session fd. On powerpc
> TCGETS is _IOR('t', 19, struct termios), and nothing that liveupdate.c
> includes declares struct termios, so the test does not build there:
>
>   liveupdate.c:560:37: error: invalid application of 'sizeof' to
>     incomplete type 'struct termios'
>
> Include <termios.h>. The test only needs a command that is not a
> liveupdate ioctl, so it does not matter that glibc's struct termios is
> larger than the kernel's on powerpc.
>
> Fixes: 6f8be8fa8e6f ("selftests/liveupdate: Test ENOTTY for unknown ioctl numbers")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Pratyush Yadav <pratyush@kernel.org>

[...]

-- 
Regards,
Pratyush Yadav

