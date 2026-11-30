Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3152606A320
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 14:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IfJsmgdc;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=S/qIpt/B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FdouCXHjNQMEbwbwzmmyUCkGUK93j3cpuqmZT6XEfF4=; b=IfJsmgdcPYKBDc
	TqJ5hfFi51VvQmZhzXACD5APnq7hIWGSW5P7Wcb4bt0XE8+ruPc8Q9BK2lrgPB6IuT/vrEGQqVybw
	Acza1Ciu7S/LfMCTdVNpr2lEZKgPPtSMVZQQkZN6XJ7UcOMnFcqVeZa/SfgrkzmrNr5WfUc3mV5yw
	2rTZXj7Tp3nLMkKxAnaf+z7zjCXbO/Ai0PvC3h8n4zQQSF+mDXq0Li0xaqOpjCFOTM5S7PX8oWwxE
	aeKO4s55mT5Sqsl+cbjhUfjuo0eDl6L/cs7GC1/IajDeuMR5XKk530bgv1Vj2fYSH9XhtaRxXVJ76
	98r7k8TgNQbPM6CXHaNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2DA-00000004qaw-2hdK;
	Mon, 30 Nov 2026 14:18:32 +0000
Received: from fanzine2.igalia.com ([213.97.179.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2D3-00000004qZn-230R
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 14:18:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=FdouCXHjNQMEbwbwzmmyUCkGUK93j3cpuqmZT6XEfF4=; t=1796048305; x=2111408305; 
	b=S/qIpt/BN6bOBNkM8adJogoiMdeuL/eGIyqa1cvgMzEVIQP97gt6DAGXlRc/B3f7ALPuB5WgC1u
	6VZ4MdLCktUaFIimFnJDchAv1q6gNPzGGdwyg5mhHWnRpytpcn2i69lDMzK065UrV/aCeuKr7/R+H
	0dyJwUK4oTZXGOp5fzoVioiqGn6rQRvi6tVpox5SnbOq+14fI/as/12hK5ZfCH6IrJm+aF8hmoTyf
	wYIYSLqijz74PmlgfaG7+Il68ffngFDUtHSg+1aoChWiynEamlGAXzjAEZpSrvTcD7QV6fmxHKLzw
	iyz55noJOe+50lQYxkleQFjWg8+r+0P/IIsQ==;
Received: from [177.83.214.207] (helo=[192.168.0.51])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1xY2Cu-00000000Arw-35Yx;
	Mon, 30 Nov 2026 15:18:16 +0100
Message-ID: <e27e23c5-bccc-70c1-e085-801ba75be394@igalia.com>
Date: Mon, 30 Nov 2026 11:18:10 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
Subject: Re: [PATCH] efi: efibc: Optionally report panic as a reboot reason
Content-Language: en-US
To: Jeremy Compostella <jeremy.compostella@intel.com>, ardb@kernel.org
Cc: ilias.apalodimas@linaro.org, linux-efi@vger.kernel.org,
 matthew.k.gumbel@intel.com, kernel-dev@igalia.com, kernel@gpiccoli.net,
 kexec mailing list <kexec@lists.infradead.org>
References: <20261108003549.745697-1-gpiccoli@igalia.com>
 <87pkw9g4ol.fsf@jcompost-mobl.amr.corp.intel.com>
From: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
In-Reply-To: <87pkw9g4ol.fsf@jcompost-mobl.amr.corp.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_061825_796606_4442AD18 
X-CRM114-Status: UNSURE (   6.85  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.8 (---)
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 17:44, Jeremy Compostella wrote:
> It looks good to me.
> 
> "Guilherme G. Piccoli" <gpiccoli@igalia.com> writes:

Thanks Jeremy! Do you agree if we add an Acked-by from you? Or maybe
other tag if you prefer?

Ard, WDYT about this one? Very minimal compared to the previous approach heh
Is it OK from your perspective?

Thanks,


Guilherme

